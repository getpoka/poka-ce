import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/services/notification_service.dart';
import 'package:poka_ce/core/utils/logger.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/features/debts/domain/i_debt_repository.dart';
import 'package:poka_ce/i18n/strings.g.dart';

/// Domain service that monitors unsettled debts/loans approaching due dates and schedules reminders.
class DebtAlertService {
  /// Creates a [DebtAlertService] with the provided [IDebtRepository].
  ///
  /// `formatAmount` turns stored ISO 4217 minor units into readable text.
  const new({required IDebtRepository debtRepository, required this._formatAmount}) : _debtRepo = debtRepository;

  final IDebtRepository _debtRepo;
  final Future<String> Function(int minorUnits) _formatAmount;

  /// Checks for unpaid debts that are due within the next 3 days or already overdue,
  /// and triggers a local notification.
  Future<void> checkAlerts() async {
    try {
      final debtsResult = await _debtRepo.getActiveDebts();
      if (debtsResult is! Success<List<DebtModel>, Failure>) return;

      final debts = debtsResult.value;
      final now = DateTime.now();

      for (final debt in debts) {
        final dueDateStr = debt.dueDate;
        if (dueDateStr == null) continue; // Safety check
        final dueDate = DateTime.parse(dueDateStr);
        // Compared in UTC so that a daylight-saving change cannot shorten a day.
        final difference = DateTime.utc(
          dueDate.year,
          dueDate.month,
          dueDate.day,
        ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
        if (difference > 3) continue;

        final amount = await _formatAmount(debt.remainingAmount);

        final isLoan = debt.type == DebtType.loan;
        final typeString = isLoan ? t.debts.debtTypeLoan : t.debts.debtTypeDebt;
        final actionString = isLoan ? t.debts.actionCollect : t.debts.actionPay;

        if (difference >= 0) {
          final whenString = difference == 0 ? t.debts.today : t.debts.inDays(days: difference);

          await notificationService.showNotification(
            id: debt.id.hashCode,
            title: t.debts.reminder(type: typeString, name: debt.personName),
            body: t.debts.reminderAlert(type: typeString, amount: amount, action: actionString, when: whenString),
          );
        } else {
          await notificationService.showNotification(
            id: debt.id.hashCode,
            title: t.debts.due(type: typeString, name: debt.personName),
            body: t.debts.overdueAlert(type: typeString, amount: amount, action: actionString),
          );
        }
      }
    } on Object catch (e, st) {
      talker.handle(e, st, 'DebtAlertService.checkAlerts');
    }
  }
}
