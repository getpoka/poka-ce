import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/core/extensions/string_extension.dart';
import 'package:poka_ce/features/recurring/domain/bill_reminder_service.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/upcoming_recurring.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_amount_format_provider.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_occurrence_controller.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_toast.dart';
import 'package:poka_ce/shared/widgets/sheets/poka_sheet.dart';
import 'package:poka_ce/theme/theme.dart';

/// Sheet to record the next occurrence of a schedule, with another amount if
/// needed, or to skip it.
class RecurringOccurrenceSheet extends HookConsumerWidget {
  /// Creates a [RecurringOccurrenceSheet] for [recurring].
  const new({required this.recurring, required this.pageContext, super.key});

  /// The schedule as it was shown when the sheet opened.
  final RecurringTransactionModel recurring;

  /// Context of the page below, where messages appear after the sheet closes.
  final BuildContext pageContext;

  /// Opens the sheet for [recurring].
  static Future<void> show(BuildContext context, {required RecurringTransactionModel recurring}) => showPokaSheet<void>(
    context: context,
    builder: (_) => RecurringOccurrenceSheet(recurring: recurring, pageContext: context),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final format = ref.watch(recurringAmountFormatProvider(recurring.accountId));
    final original = recurring.amount.toMajorExpression(precision: format.precision);
    final amountController = useTextEditingController(text: original);
    final formKey = useMemoized(GlobalKey<FormState>.new);
    final isBusy = useState(false);
    final controller = ref.watch(recurringOccurrenceControllerProvider);
    final reminders = ref.watch(billReminderServiceProvider);

    // The decimals can arrive after the sheet has opened.
    final shown = useRef(original);
    useEffect(() {
      if (amountController.text == shown.value && original != shown.value) {
        unawaited(Future.microtask(() => amountController.text = original));
      }
      shown.value = original;
      return null;
    }, [original]);

    /// Runs [action], closes the sheet and returns whether it changed anything.
    Future<bool> settle(Future<Result<bool, Failure>> Function() action) async {
      isBusy.value = true;
      final result = await action();
      if (!context.mounted) return false;
      isBusy.value = false;
      switch (result) {
        case Success(:final value):
          Navigator.of(context).pop();
          return value;
        case ErrorResult(:final error):
          showPokaToast(context: context, title: Text(error.message), variant: FToastVariant.destructive);
          return false;
      }
    }

    Future<void> record() async {
      if (!formKey.currentState!.validate()) return;
      final amount = amountController.text.toMinorUnits(precision: format.precision);
      final changed = await settle(() => controller.record(recurring, amount: amount));
      if (!changed) return;
      if (pageContext.mounted) showPokaToast(context: pageContext, title: Text(t.recurring.occurrenceRecorded));
      unawaited(reminders.requestPermission());
    }

    Future<void> skip() async {
      final changed = await settle(() => controller.skip(recurring));
      if (!changed) return;
      final nextDate = await controller.nextDateOf(recurring);
      if (nextDate == null || !pageContext.mounted) return;
      showPokaActionToast(
        context: pageContext,
        title: Text(t.recurring.occurrenceSkipped(date: DateFormat.MMMd().format(DateTime.parse(nextDate)))),
        actionLabel: t.common.undo,
        onAction: () => controller.undoSkip(recurring, skippedTo: nextDate),
      );
    }

    return PokaSheet(
      title: DateFormat.yMMMMd().format(DateTime.parse(recurring.nextDate)),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FTextFormField(
              key: const Key('occurrence-amount'),
              control: FTextFieldControl.managed(controller: amountController),
              label: Text(
                format.symbol == null ? recurring.displayName : '${recurring.displayName} (${format.symbol})',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) => (value ?? '').toMinorUnits(precision: format.precision) > 0
                  ? null
                  : t.recurring.amountGreaterThanZero,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: FButton(
                    key: const Key('occurrence-skip'),
                    variant: FButtonVariant.outline,
                    onPress: isBusy.value ? null : skip,
                    child: Text(t.recurring.skip),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FButton(
                    key: const Key('occurrence-record'),
                    onPress: isBusy.value ? null : record,
                    child: Text(t.recurring.record),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
