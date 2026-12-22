import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:result_dart/result_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'backup_service.g.dart';

/// Provider that exposes an instance of [BackupService].
@riverpod
BackupService backupService(Ref ref) => BackupService();

/// Service responsible for creating AES-GCM encrypted database backups
/// and restoring encrypted backups back to the active SQLite file.
class BackupService {
  /// The default SQLite database file name.
  final String dbName = 'poka.sqlite';
  final _cipher = AesGcm.with256bits();
  final _kdf = Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: 100000, bits: 256);

  /// Generates a backup filename: poka-YYYYMMDD-HHmmss.sqlite
  String _generateBackupFilename() {
    final now = DateTime.now();
    final formatter = DateFormat('yyyyMMdd-HHmmss');
    return 'poka-${formatter.format(now)}.sqlite';
  }

  /// Derives a SecretKey from the given password and salt
  Future<SecretKey> _deriveKey(String password, List<int> salt) async {
    final secretKey = SecretKey(utf8.encode(password));
    return await _kdf.deriveKey(secretKey: secretKey, nonce: salt);
  }

  /// Encrypts the active database and returns the temporary encrypted [File].
  ///
  /// Uses PBKDF2 with HMAC-SHA256 for key derivation and AES-GCM 256-bit for authenticated encryption.
  /// The resulting file packages the salt (12 bytes), GCM nonce (12 bytes), authentication tag MAC (16 bytes),
  /// and ciphertext in order.
  Future<Result<File>> createEncryptedBackup(String password, {Future<void> Function()? onBeforeRead}) async {
    try {
      await onBeforeRead?.call();
      final docsFolder = await getApplicationDocumentsDirectory();
      final supportFolder = await getApplicationSupportDirectory();

      File? dbFile;
      final possiblePaths = [p.join(supportFolder.path, dbName), p.join(docsFolder.path, dbName)];

      for (final path in possiblePaths) {
        final f = File(path);
        if (f.existsSync()) {
          dbFile = f;
          break;
        }
      }

      if (dbFile == null) {
        return Failure(Exception('Database file not found'));
      }

      final dbBytes = await dbFile.readAsBytes();

      // Generate a random salt (12 bytes) and nonce (12 bytes for GCM)
      final salt = _cipher.newNonce();
      final nonce = _cipher.newNonce();

      // Derive encryption key using PBKDF2
      final key = await _deriveKey(password, salt);

      // Perform authenticated encryption with AES-GCM
      final secretBox = await _cipher.encrypt(dbBytes, secretKey: key, nonce: nonce);

      // Pack the salt, nonce, mac, and cipherText into a single binary file.
      // Binary envelope: [salt(12)] [nonce(12)] [mac(16)] [cipherText(N)]
      // This self-contained structure allows stateless restoration without external metadata.
      final b = BytesBuilder()
        ..add(salt)
        ..add(nonce)
        ..add(secretBox.mac.bytes)
        ..add(secretBox.cipherText);

      final tempDir = await getTemporaryDirectory();
      final backupFile = File(p.join(tempDir.path, _generateBackupFilename()));
      await backupFile.writeAsBytes(b.toBytes(), flush: true);

      return Success(backupFile);
    } on Exception catch (e) {
      return Failure(Exception('Failed to create backup: $e'));
    }
  }

  /// Decrypts the given backup file at [backupFilePath] and overwrites the active database file.
  ///
  /// Unpacks the binary envelope, derives the AES key with the embedded salt, and verifies
  /// the authentication tag before writing back to disk to prevent corrupted restores.
  Future<Result<Unit>> restoreEncryptedBackup(
    String backupFilePath,
    String password, {
    Future<void> Function()? onBeforeWrite,
  }) async {
    try {
      final backupFile = File(backupFilePath);
      if (!backupFile.existsSync()) {
        return Failure(Exception('Backup file not found'));
      }

      // Enforce backup file size limit (< 50MB) to prevent OOM
      final fileLength = await backupFile.length();
      if (fileLength > 50 * 1024 * 1024) {
        return Failure(Exception('Backup file exceeds maximum allowed size (50MB)'));
      }

      final fileBytes = await backupFile.readAsBytes();

      // Expected minimum length: 12 (salt) + 12 (nonce) + 16 (mac) = 40 bytes
      if (fileBytes.length < 40) {
        return Failure(Exception('Invalid backup file format'));
      }

      // Unpack
      final salt = fileBytes.sublist(0, 12);
      final nonce = fileBytes.sublist(12, 24);
      final macBytes = fileBytes.sublist(24, 40);
      final cipherText = fileBytes.sublist(40);

      // Derive key
      final key = await _deriveKey(password, salt);

      final secretBox = SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes));

      // Decrypt
      // This will throw if password/mac is wrong
      final clearText = await _cipher.decrypt(secretBox, secretKey: key);

      // Verify SQLite 3 magic header: "SQLite format 3\000"
      const sqliteMagic = [
        0x53,
        0x51,
        0x4C,
        0x69,
        0x74,
        0x65,
        0x20,
        0x66,
        0x6F,
        0x72,
        0x6D,
        0x61,
        0x74,
        0x20,
        0x33,
        0x00,
      ];
      if (clearText.length < 16) {
        return Failure(Exception('Corrupted backup: invalid database size'));
      }
      for (var i = 0; i < 16; i++) {
        if (clearText[i] != sqliteMagic[i]) {
          return Failure(Exception('Invalid backup file: not a valid SQLite database'));
        }
      }

      final docsFolder = await getApplicationDocumentsDirectory();
      final supportFolder = await getApplicationSupportDirectory();

      File? dbFile;
      final possiblePaths = [p.join(supportFolder.path, dbName), p.join(docsFolder.path, dbName)];

      for (final path in possiblePaths) {
        final f = File(path);
        if (f.existsSync()) {
          dbFile = f;
          break;
        }
      }

      dbFile ??= File(p.join(supportFolder.path, dbName));

      // Write the whole backup next to the live database first. If this fails,
      // for example because storage is full, the current data is untouched.
      final stagedFile = File('${dbFile.path}.restore');
      try {
        await stagedFile.writeAsBytes(clearText, flush: true);

        // Closing the database also folds its WAL into the main file.
        await onBeforeWrite?.call();

        // Remove stale WAL and SHM files so SQLite does not replay old pages.
        for (final suffix in const ['-wal', '-shm']) {
          final journal = File('${dbFile.path}$suffix');
          if (journal.existsSync()) await journal.delete();
        }

        // Same folder, so the rename replaces the database in a single step.
        await stagedFile.rename(dbFile.path);
      } finally {
        if (stagedFile.existsSync()) await stagedFile.delete();
      }

      return const Success(unit);
    } on Exception catch (e) {
      return Failure(Exception('Invalid password or corrupted file: $e'));
    }
  }
}
