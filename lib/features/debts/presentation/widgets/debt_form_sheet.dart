import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/core/extensions/string_extension.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/categories/presentation/controllers/category_list_notifier.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/dashboard_notifier.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/features/debts/presentation/controllers/debt_form_notifier.dart';
import 'package:poka_ce/features/debts/presentation/widgets/debt_date_picker.dart';
import 'package:poka_ce/features/debts/presentation/widgets/debt_scope_tile.dart';
import 'package:poka_ce/features/debts/presentation/widgets/debt_type_selector.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_category_selector.dart';
import 'package:poka_ce/shared/widgets/poka_form_label.dart';
import 'package:poka_ce/shared/widgets/poka_pocket_selector.dart';
import 'package:poka_ce/shared/widgets/poka_toast.dart';
import 'package:poka_ce/shared/widgets/sheets/poka_sheet.dart';
import 'package:poka_ce/theme/theme.dart';

class DebtFormSheet extends HookConsumerWidget {
  const new({
    super.key,
    this.initialDebt,
    this.initialPersonName,
    this.initialType,
    this.initialAmount,
    this.initialDisbursedAmount,
    this.initialDueDate,
    this.initialNote,
    this.initialAccountId,
    this.initialCategoryId,
  });

  final DebtModel? initialDebt;
  final String? initialPersonName;
  final DebtType? initialType;
  final int? initialAmount;
  final int? initialDisbursedAmount;
  final DateTime? initialDueDate;
  final String? initialNote;
  final String? initialAccountId;
  final String? initialCategoryId;

  static Future<void> show(
    BuildContext context, {
    DebtModel? initialDebt,
    String? initialPersonName,
    DebtType? initialType,
    int? initialAmount,
    int? initialDisbursedAmount,
    DateTime? initialDueDate,
    String? initialNote,
    String? initialAccountId,
    String? initialCategoryId,
  }) {
    return showPokaSheet(
      context: context,
      persistent: true,
      builder: (context) => DebtFormSheet(
        initialDebt: initialDebt,
        initialPersonName: initialPersonName,
        initialType: initialType,
        initialAmount: initialAmount,
        initialDisbursedAmount: initialDisbursedAmount,
        initialDueDate: initialDueDate,
        initialNote: initialNote,
        initialAccountId: initialAccountId,
        initialCategoryId: initialCategoryId,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(debtFormProvider.notifier);
    final state = ref.watch(debtFormProvider);

    useEffect(
      () {
        Future.microtask(
          () => notifier.init(
            initialDebt,
            initialPersonName: initialPersonName,
            initialType: initialType,
            initialAmount: initialAmount,
            initialDisbursedAmount: initialDisbursedAmount,
            initialDueDate: initialDueDate,
            initialNote: initialNote,
            initialAccountId: initialAccountId,
            initialCategoryId: initialCategoryId,
          ),
        );
        return null;
      },
      [
        initialDebt,
        initialPersonName,
        initialType,
        initialAmount,
        initialDisbursedAmount,
        initialDueDate,
        initialNote,
        initialAccountId,
        initialCategoryId,
      ],
    );

    final precision = ref.watch(settingsProvider).settings?.baseCurrency?.precision ?? 0;
    final currencySymbol = ref.watch(settingsProvider).settings?.baseCurrency?.symbol ?? '';
    final isEditing = initialDebt != null;

    final initialDisbursed = initialDebt != null
        ? initialDebt!.effectiveDisbursedAmount
        : (initialDisbursedAmount ?? initialAmount ?? state.disbursedAmount ?? state.amount);

    final initialTotal = initialDebt?.amount ?? initialAmount ?? state.amount;

    final personController = useTextEditingController(
      text: initialDebt?.personName ?? initialPersonName ?? state.personName,
    );
    final disbursedAmountController = useTextEditingController(
      text: initialDisbursed > 0 ? initialDisbursed.toMajorExpression(precision: precision) : '',
    );
    final amountController = useTextEditingController(
      text: initialTotal > 0 ? initialTotal.toMajorExpression(precision: precision) : '',
    );
    final noteController = useTextEditingController(text: initialDebt?.note ?? initialNote ?? state.note ?? '');

    final hasCustomTotal = useRef<bool>(isEditing && (initialDebt?.interestAmount ?? 0) > 0);

    useEffect(() {
      void onPerson() {
        if (state.personName != personController.text) notifier.setPersonName(personController.text);
      }

      void onDisbursedAmount() {
        final val = disbursedAmountController.text.toMinorUnits(precision: precision);
        if (state.disbursedAmount != val) notifier.setDisbursedAmount(val);

        if (!hasCustomTotal.value) {
          amountController.text = disbursedAmountController.text;
          if (state.amount != val) notifier.setAmount(val);
        }
      }

      void onAmount() {
        final val = amountController.text.toMinorUnits(precision: precision);
        final disbursedVal = disbursedAmountController.text.toMinorUnits(precision: precision);
        if (val != disbursedVal && amountController.text.isNotEmpty) {
          hasCustomTotal.value = true;
        }
        if (state.amount != val) notifier.setAmount(val);
      }

      void onNote() {
        if (state.note != noteController.text) notifier.setNote(noteController.text);
      }

      personController.addListener(onPerson);
      disbursedAmountController.addListener(onDisbursedAmount);
      amountController.addListener(onAmount);
      noteController.addListener(onNote);
      return () {
        personController.removeListener(onPerson);
        disbursedAmountController.removeListener(onDisbursedAmount);
        amountController.removeListener(onAmount);
        noteController.removeListener(onNote);
      };
    }, [personController, disbursedAmountController, amountController, noteController, precision]);

    ref.listen(debtFormProvider, (prev, next) {
      if (next.isSuccess && (prev?.isSuccess != true)) {
        Navigator.of(context).pop();
      }
      if (next.error != null && next.error != prev?.error) {
        showPokaToast(context: context, title: Text(next.error!), variant: FToastVariant.destructive);
      }
    });

    final categories = ref.watch(categoryListProvider).value ?? <CategoryModel>[];
    final accounts = ref.watch(dashboardProvider).accounts;

    final selectedCategory = categories.where((c) => c.id == state.categoryId).firstOrNull;
    final selectedAccount = accounts.where((a) => a.id == state.accountId).firstOrNull;

    final formKey = useMemoized(GlobalKey<FormState>.new);
    final effectiveDisbursed = state.disbursedAmount ?? state.amount;
    final interestAmount = state.amount > effectiveDisbursed ? state.amount - effectiveDisbursed : 0;

    return PokaSheet(
      title: isEditing ? t.debts.editRecord : t.debts.newRecord,
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DebtTypeSelector(selected: state.type, onChanged: isEditing ? null : notifier.setType),
            const SizedBox(height: 12),
            FTextFormField(
              control: FTextFieldControl.managed(controller: personController),
              label: Text(t.debts.personName),
              hint: t.debts.egJohnDoe,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) => value == null || value.trim().isEmpty ? t.debts.personNameCannotBeEmpty : null,
            ),
            const SizedBox(height: 12),
            FTextFormField(
              control: FTextFieldControl.managed(controller: disbursedAmountController),
              label: Text(t.debts.principalAmount),
              hint: '0',
              keyboardType: TextInputType.number,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                final amount = (value ?? '').toMinorUnits(precision: precision);
                if (amount <= 0) return t.debts.amountGreaterThanZero;
                return null;
              },
            ),
            const SizedBox(height: 12),
            FTextFormField(
              control: FTextFieldControl.managed(controller: amountController),
              label: Text(state.type == DebtType.debt ? t.debts.totalRepaymentAmount : t.debts.totalReceivableAmount),
              hint: '0',
              keyboardType: TextInputType.number,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                final total = (value ?? '').toMinorUnits(precision: precision);
                final disbursed = disbursedAmountController.text.toMinorUnits(precision: precision);
                if (total <= 0) return t.debts.amountGreaterThanZero;
                if (total < disbursed) return t.debts.totalAmountMustBeGreaterOrEqual;
                return null;
              },
            ),
            if (interestAmount > 0) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: context.theme.colors.muted,
                  borderRadius: context.theme.style.borderRadius.sm,
                ),
                child: Row(
                  children: [
                    Icon(FPhosphorIcons.trendUp, size: 14, color: context.theme.colors.primary),
                    const SizedBox(width: 6),
                    Text(
                      '${t.debts.interestFee}: ${interestAmount.toCurrencyFormat(symbol: currencySymbol, precision: precision)}',
                      style: context.theme.typography.bodySecondary.copyWith(
                        color: context.theme.colors.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            if (!isEditing) ...[
              FormField<String>(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                initialValue: state.categoryId.isEmpty ? null : state.categoryId,
                validator: (value) => (value == null || value.isEmpty) ? t.debts.selectCategoryAndAccount : null,
                builder: (fieldState) => FLabel(
                  layout: FLabelLayout.vertical,
                  label: Text(t.debts.transactionBinding),
                  error: fieldState.hasError ? Text(fieldState.errorText!) : null,
                  child: FCard(
                    child: Column(
                      children: [
                        DebtScopeTile(
                          key: const Key('debt-category-selector'),
                          icon: FPhosphorIcons.tag,
                          label: t.debts.category,
                          value: selectedCategory?.name ?? t.debts.selectCategoryPrompt,
                          hasValue: selectedCategory != null,
                          onTap: () async {
                            final cat = await PokaCategorySelector.show(context, categories: categories);
                            if (cat != null) {
                              notifier.setCategoryId(cat.id);
                              fieldState.didChange(cat.id);
                            }
                          },
                        ),
                        const FDivider(),
                        DebtScopeTile(
                          key: const Key('debt-account-selector'),
                          icon: FPhosphorIcons.wallet,
                          label: t.debts.account,
                          value: selectedAccount?.name ?? t.debts.selectAccountPrompt,
                          hasValue: selectedAccount != null,
                          onTap: () async {
                            final acc = await PokaPocketSelector.show(context, accounts: accounts);
                            if (acc != null) notifier.setAccountId(acc.id);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: context.theme.colors.muted,
                  borderRadius: context.theme.style.borderRadius.sm,
                ),
                child: Row(
                  children: [
                    Icon(FPhosphorIcons.info, size: 14, color: context.theme.colors.mutedForeground),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        state.type == DebtType.debt ? t.debts.debtBindingHelp : t.debts.loanBindingHelp,
                        style: context.theme.typography.bodySecondary.copyWith(
                          color: context.theme.colors.mutedForeground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            DebtDatePicker(
              date: state.dueDate,
              onChanged: notifier.setDueDate,
              onClear: () => notifier.setDueDate(null),
            ),
            const SizedBox(height: 12),
            FTextFormField(
              control: FTextFieldControl.managed(controller: noteController),
              label: PokaFormLabel(t.debts.noteLabel, isOptional: true),
              hint: t.debts.egDinnerLastFriday,
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            if (state.isSaving)
              const Center(child: FCircularProgress())
            else
              FButton(
                onPress: () {
                  if (formKey.currentState!.validate()) {
                    notifier.save();
                  }
                },
                child: Text(isEditing ? t.debts.saveChanges : t.debts.createRecord),
              ),
          ],
        ),
      ),
    );
  }
}
