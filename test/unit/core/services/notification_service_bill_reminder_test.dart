import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poka_ce/core/services/notification_service.dart';
import 'package:timezone/timezone.dart';

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

void main() {
  late _MockPlugin plugin;
  late NotificationService service;

  setUpAll(() {
    registerFallbackValue(TZDateTime.utc(2026));
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.inexactAllowWhileIdle);
  });
  setUp(() {
    plugin = _MockPlugin();
    service = NotificationService.internal(plugin: plugin);
  });

  test('schedules the exact local moment without needing an alarm permission', () async {
    when(
      () => plugin.zonedSchedule(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((_) async {});
    final at = DateTime(2026, 12, 24, 9);

    await service.scheduleBillReminder(recurringId: 'r1', title: 'Rent', body: 'Due tomorrow', at: at);

    final captured = verify(
      () => plugin.zonedSchedule(
        id: captureAny(named: 'id'),
        title: 'Rent',
        body: 'Due tomorrow',
        scheduledDate: captureAny(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: 'bill:r1',
      ),
    ).captured;
    expect(captured[0] as int, inInclusiveRange(0, 0x7fffffff));
    expect((captured[1] as TZDateTime).isAtSameMomentAs(at), isTrue);
  });

  test('cancels only payment reminders', () async {
    when(plugin.pendingNotificationRequests).thenAnswer(
      (_) async => const [
        PendingNotificationRequest(1, 'a', 'b', 'bill:r1'),
        PendingNotificationRequest(2, 'a', 'b', 'budget-1'),
        PendingNotificationRequest(3, 'a', 'b', null),
      ],
    );
    when(() => plugin.cancel(id: any(named: 'id'))).thenAnswer((_) async {});
    await service.cancelBillReminders();
    verify(() => plugin.cancel(id: 1)).called(1);
    verifyNever(() => plugin.cancel(id: 2));
    verifyNever(() => plugin.cancel(id: 3));
  });
}
