import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:poka_ce/core/utils/logger.dart';
import 'package:timezone/timezone.dart';

/// Service managing native local notification initialization and dispatching.
class NotificationService {
  /// Returns the singleton [NotificationService] instance.
  factory() => _instance;
  new internal({FlutterLocalNotificationsPlugin? plugin})
    : _flutterLocalNotificationsPlugin = plugin ?? FlutterLocalNotificationsPlugin();
  static final NotificationService _instance = NotificationService.internal();

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
  bool _initialized = false;

  /// Initializes notification plugin settings for Android and iOS.
  Future<void> init() async {
    if (_initialized) return;

    try {
      const initializationSettingsAndroid = AndroidInitializationSettings('ic_stat_notification');
      const initializationSettingsDarwin = DarwinInitializationSettings();

      const initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsDarwin,
      );

      await _flutterLocalNotificationsPlugin.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse: (details) async {},
      );
      _initialized = true;
      talker.info('NotificationService initialized');
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.init');
    }
  }

  /// Checks whether notification permission is granted by the host OS.
  Future<bool> hasNotificationPermission() async {
    try {
      final android = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        return await android.areNotificationsEnabled() ?? false;
      }

      final ios = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        final permissions = await ios.checkPermissions();
        return permissions?.isEnabled ?? false;
      }

      final macos = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>();
      if (macos != null) {
        final permissions = await macos.checkPermissions();
        return permissions?.isEnabled ?? false;
      }

      return true;
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.hasNotificationPermission');
      return false;
    }
  }

  /// Requests notification runtime permissions from the host OS (Android 13+ and iOS).
  Future<bool> requestNotificationPermission() async {
    try {
      final android = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        return await android.requestNotificationsPermission() ?? false;
      }

      final ios = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        return await ios.requestPermissions(alert: true, badge: true, sound: true) ?? false;
      }

      final macos = _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>();
      if (macos != null) {
        return await macos.requestPermissions(alert: true, badge: true, sound: true) ?? false;
      }

      return true;
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.requestNotificationPermission');
      return false;
    }
  }

  /// Displays a budget alert notification with high priority.
  Future<void> showNotification({required int id, required String title, required String body, String? payload}) async {
    try {
      const androidPlatformChannelSpecifics = AndroidNotificationDetails(
        'poka_ce_budget_alerts',
        'Budget Alerts',
        channelDescription: 'Notifications for when you exceed your budget thresholds',
        importance: Importance.high,
        priority: Priority.high,
      );
      const darwinPlatformChannelSpecifics = DarwinNotificationDetails();

      const platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: darwinPlatformChannelSpecifics,
      );

      await _flutterLocalNotificationsPlugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: platformChannelSpecifics,
        payload: payload,
      );
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.showNotification');
    }
  }

  /// Displays a periodic offline backup reminder notification.
  Future<void> showBackupReminderNotification({required String title, required String body, String? payload}) async {
    try {
      const androidPlatformChannelSpecifics = AndroidNotificationDetails(
        'poka_ce_backup_reminders',
        'Backup Reminders',
        channelDescription: 'Reminders to periodically back up your financial data',
      );
      const darwinPlatformChannelSpecifics = DarwinNotificationDetails();

      const platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: darwinPlatformChannelSpecifics,
      );

      await _flutterLocalNotificationsPlugin.show(
        id: 9999,
        title: title,
        body: body,
        notificationDetails: platformChannelSpecifics,
        payload: payload,
      );
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.showBackupReminderNotification');
    }
  }

  static const String _billPayloadPrefix = 'bill:';

  /// Schedules a reminder for the payment of schedule [recurringId] at local time [at].
  ///
  /// The time is inexact, which needs no extra permission on Android.
  Future<void> scheduleBillReminder({
    required String recurringId,
    required String title,
    required String body,
    required DateTime at,
  }) async {
    try {
      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          'poka_ce_bill_reminders',
          'Upcoming Bills',
          channelDescription: 'Reminders the day before a scheduled payment is due',
        ),
        iOS: DarwinNotificationDetails(),
      );
      final payload = '$_billPayloadPrefix$recurringId';
      await _flutterLocalNotificationsPlugin.zonedSchedule(
        id: payload.hashCode & 0x7fffffff,
        title: title,
        body: body,
        scheduledDate: TZDateTime.from(at, UTC),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: payload,
      );
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.scheduleBillReminder');
    }
  }

  /// Cancels every reminder made with [scheduleBillReminder] that is still pending.
  Future<void> cancelBillReminders() async {
    try {
      final pending = await _flutterLocalNotificationsPlugin.pendingNotificationRequests();
      for (final request in pending) {
        if (request.payload?.startsWith(_billPayloadPrefix) ?? false) {
          await _flutterLocalNotificationsPlugin.cancel(id: request.id);
        }
      }
    } on Object catch (e, st) {
      talker.handle(e, st, 'NotificationService.cancelBillReminders');
    }
  }
}

/// Global singleton instance of [NotificationService].
final notificationService = NotificationService();
