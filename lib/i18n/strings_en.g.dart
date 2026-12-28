///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$accounts$en accounts = Translations$accounts$en.internal(_root);
	late final Translations$app$en app = Translations$app$en.internal(_root);
	late final Translations$backup$en backup = Translations$backup$en.internal(_root);
	late final Translations$budgets$en budgets = Translations$budgets$en.internal(_root);
	late final Translations$calendar$en calendar = Translations$calendar$en.internal(_root);
	late final Translations$categories$en categories = Translations$categories$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$dashboard$en dashboard = Translations$dashboard$en.internal(_root);
	late final Translations$debts$en debts = Translations$debts$en.internal(_root);
	Map<String, String> get error => {
		'generic': 'An unexpected error occurred',
		'network': 'Please check your connection and try again',
		'database': 'Failed to access local data',
	};
	late final Translations$goals$en goals = Translations$goals$en.internal(_root);
	late final Translations$icons$en icons = Translations$icons$en.internal(_root);
	late final Translations$lock$en lock = Translations$lock$en.internal(_root);
	late final Translations$onboarding$en onboarding = Translations$onboarding$en.internal(_root);
	late final Translations$recurring$en recurring = Translations$recurring$en.internal(_root);
	late final Translations$reports$en reports = Translations$reports$en.internal(_root);
	late final Translations$settings$en settings = Translations$settings$en.internal(_root);
	late final Translations$shared$en shared = Translations$shared$en.internal(_root);
	late final Translations$transactions$en transactions = Translations$transactions$en.internal(_root);
}

// Path: accounts
class Translations$accounts$en {
	Translations$accounts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account Name'
	String get accountName => 'Account Name';

	/// en: 'Pocket Name'
	String get pocketName => 'Pocket Name';

	/// en: 'Initial Balance'
	String get initialBalance => 'Initial Balance';

	/// en: 'Icon'
	String get icon => 'Icon';

	/// en: 'Color'
	String get color => 'Color';

	/// en: 'Assets'
	String get assets => 'Assets';

	/// en: 'Liability'
	String get liability => 'Liability';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'Balance'
	String get balance => 'Balance';

	/// en: 'Wallets & Pockets'
	String get walletsPockets => 'Wallets & Pockets';

	/// en: 'Accounts'
	String get accounts => 'Accounts';

	/// en: 'Main Accounts'
	String get mainAccounts => 'Main Accounts';

	/// en: 'Delete Account'
	String get deleteAccount => 'Delete Account';

	/// en: 'Delete this account, its pockets and all their transactions? Balances of your other accounts stay the same. This cannot be undone.'
	String get deleteAccountWarning => 'Delete this account, its pockets and all their transactions? Balances of your other accounts stay the same. This cannot be undone.';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Total Balance'
	String get totalBalance => 'Total Balance';

	/// en: 'Pockets'
	String get pockets => 'Pockets';

	/// en: 'Delete Pocket'
	String get deletePocket => 'Delete Pocket';

	/// en: 'Main pocket cannot be deleted'
	String get cannotDeleteMainPocket => 'Main pocket cannot be deleted';

	/// en: 'Main'
	String get mainPocket => 'Main';

	/// en: 'Delete this pocket and all its transactions? Balances of your other accounts stay the same. This cannot be undone.'
	String get deletePocketWarning => 'Delete this pocket and all its transactions? Balances of your other accounts stay the same. This cannot be undone.';

	/// en: 'Name cannot be empty'
	String get nameCannotBeEmpty => 'Name cannot be empty';

	/// en: 'e.g., Main Wallet'
	String get egMainWallet => 'e.g., Main Wallet';

	/// en: 'e.g., Groceries, Holiday'
	String get egPocket => 'e.g., Groceries, Holiday';

	/// en: 'Select Icon'
	String get selectIcon => 'Select Icon';

	/// en: 'Allowed Categories'
	String get allowedCategories => 'Allowed Categories';

	/// en: 'Transactions'
	String get transactions => 'Transactions';

	/// en: 'Edit Account'
	String get editAccount => 'Edit Account';

	/// en: 'Edit Pocket'
	String get editPocket => 'Edit Pocket';

	/// en: 'Update name, icon, or color'
	String get updateNameIconOrColor => 'Update name, icon, or color';

	/// en: 'Permanently remove this account'
	String get permanentlyRemoveThisAccount => 'Permanently remove this account';

	/// en: 'See All'
	String get seeAll => 'See All';

	/// en: 'No transactions yet'
	String get noTransactionsYet => 'No transactions yet';

	/// en: 'Transactions recorded in this account will appear here.'
	String get accountTransactionsSubtitle => 'Transactions recorded in this account will appear here.';

	/// en: 'Transactions recorded in this pocket will appear here.'
	String get pocketTransactionsSubtitle => 'Transactions recorded in this pocket will appear here.';

	/// en: 'Add Account'
	String get addAccount => 'Add Account';

	/// en: 'No accounts found.'
	String get noAccountsFound => 'No accounts found.';

	/// en: 'Add Pocket'
	String get addPocket => 'Add Pocket';

	/// en: 'No pockets yet'
	String get noPocketsYet => 'No pockets yet';

	/// en: 'Pockets help you split your wallet into categories. Your current balance will move to a "Main" pocket automatically.'
	String get pocketsHelpYouSplitYourWalletIntoCategories => 'Pockets help you split your wallet into categories. Your current balance will move to a "Main" pocket automatically.';

	/// en: 'Active Account'
	String get activeAccount => 'Active Account';

	/// en: 'Inactive accounts will be hidden'
	String get inactiveAccountsWillBeHidden => 'Inactive accounts will be hidden';

	/// en: 'No categories available.'
	String get noCategoriesAvailable => 'No categories available.';

	/// en: 'No accounts found'
	String get noAccountsFound1 => 'No accounts found';

	/// en: '{{count}} subcategor(ies)'
	String subcategoriesCount({required Object count}) => '${count} subcategor(ies)';

	/// en: '(one) {1 pocket} (other) {{{count}} pockets}'
	String pocketsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(count,
		one: '1 pocket',
		other: '${count} pockets',
	);

	/// en: 'Total Active Accounts'
	String get totalActiveAccounts => 'Total Active Accounts';

	/// en: 'No Accounts Yet'
	String get noAccountsYet => 'No Accounts Yet';

	/// en: 'Tap the button below to add your first account'
	String get tapTheButtonBelowToAddYourFirstAccount => 'Tap the button below to add your first account';

	/// en: 'All categories allowed'
	String get allCategoriesAllowed => 'All categories allowed';

	/// en: '{{count}} categories selected'
	String categoriesSelected({required Object count}) => '${count} categories selected';

	/// en: '{{percent}}% of account'
	String ratioOfAccount({required Object percent}) => '${percent}% of account';

	/// en: 'No main accounts yet.'
	String get noMainAccountsYet => 'No main accounts yet.';

	/// en: '{{percent}}% of assets'
	String percentOfAssets({required Object percent}) => '${percent}% of assets';

	/// en: 'Recent Transactions'
	String get recentTransactions => 'Recent Transactions';

	/// en: 'Recent Transactions ({{count}})'
	String recentTransactionsCount({required Object count}) => 'Recent Transactions (${count})';

	/// en: 'Reconcile Balance'
	String get reconcileBalance => 'Reconcile Balance';

	/// en: 'Align app balance with real account balance'
	String get reconcileBalanceSubtitle => 'Align app balance with real account balance';

	/// en: 'Balance in Poka'
	String get currentBalanceInPoka => 'Balance in Poka';

	/// en: 'Actual Balance'
	String get actualBalance => 'Actual Balance';

	/// en: 'Difference'
	String get difference => 'Difference';

	/// en: 'Adjustment (Expense)'
	String get adjustmentExpense => 'Adjustment (Expense)';

	/// en: 'Adjustment (Income)'
	String get adjustmentIncome => 'Adjustment (Income)';

	/// en: 'Balance Adjustment'
	String get balanceAdjustment => 'Balance Adjustment';

	/// en: 'Save Adjustment'
	String get saveAdjustment => 'Save Adjustment';

	/// en: 'Balances match, no adjustment needed'
	String get balancesMatch => 'Balances match, no adjustment needed';

	/// en: 'Note (Optional)'
	String get noteOptional => 'Note (Optional)';

	/// en: 'Reconcile Account Balance'
	String get reconcileAccount => 'Reconcile Account Balance';
}

// Path: app
class Translations$app$en {
	Translations$app$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Poka'
	String get name => 'Poka';

	/// en: 'Your personal finance companion'
	String get tagline => 'Your personal finance companion';

	late final Translations$app$nav$en nav = Translations$app$nav$en.internal(_root);

	/// en: 'Terms of Service'
	String get termsOfService => 'Terms of Service';

	/// en: 'Privacy Policy'
	String get privacyPolicy => 'Privacy Policy';
}

// Path: backup
class Translations$backup$en {
	Translations$backup$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Backup & Restore'
	String get title => 'Backup & Restore';

	/// en: 'Backup'
	String get backupAction => 'Backup';

	/// en: 'Restore'
	String get restoreAction => 'Restore';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Confirm Password'
	String get confirmPassword => 'Confirm Password';

	/// en: 'Passwords do not match'
	String get passwordsDoNotMatch => 'Passwords do not match';

	/// en: 'Backup successful'
	String get backupSuccess => 'Backup successful';

	/// en: 'Restore successful'
	String get restoreSuccess => 'Restore successful';

	/// en: 'Incorrect password or corrupted file'
	String get incorrectPassword => 'Incorrect password or corrupted file';

	/// en: 'Enter password to encrypt backup'
	String get enterPasswordToEncrypt => 'Enter password to encrypt backup';

	/// en: 'Enter password to decrypt backup'
	String get enterPasswordToDecrypt => 'Enter password to decrypt backup';

	/// en: 'Please restart the app to apply changes.'
	String get pleaseRestart => 'Please restart the app to apply changes.';

	/// en: 'Password is required'
	String get passwordRequired => 'Password is required';

	/// en: 'Backup Reminder'
	String get reminder => 'Backup Reminder';

	/// en: 'Periodically remind you to back up your data'
	String get reminderDesc => 'Periodically remind you to back up your data';

	/// en: 'Off'
	String get reminderOff => 'Off';

	/// en: 'Weekly'
	String get reminderWeekly => 'Weekly';

	/// en: 'Monthly'
	String get reminderMonthly => 'Monthly';

	/// en: 'Time to Back Up Your Data'
	String get reminderNotificationTitle => 'Time to Back Up Your Data';

	/// en: 'It has been a while since your last backup. Keep your financial data safe by creating a backup now.'
	String get reminderNotificationBody => 'It has been a while since your last backup. Keep your financial data safe by creating a backup now.';

	/// en: 'Backup reminder updated'
	String get reminderSaved => 'Backup reminder updated';

	/// en: 'Restoring will replace all current data with the data from the selected backup file. Any unbacked-up changes will be lost. Do you want to proceed?'
	String get restoreWarningDesc => 'Restoring will replace all current data with the data from the selected backup file. Any unbacked-up changes will be lost. Do you want to proceed?';

	/// en: 'Send Test Notification'
	String get sendTestNotification => 'Send Test Notification';

	/// en: 'Test reminder notification sent'
	String get testNotificationSent => 'Test reminder notification sent';

	/// en: 'Local Backup Reminder'
	String get permissionRationaleTitle => 'Local Backup Reminder';

	/// en: 'Poka needs notification permission to remind you to back up your data periodically. Reminders run completely offline on your device with zero tracking or analytics.'
	String get permissionRationaleDesc => 'Poka needs notification permission to remind you to back up your data periodically. Reminders run completely offline on your device with zero tracking or analytics.';

	/// en: 'Allow Notifications'
	String get allowNotifications => 'Allow Notifications';

	/// en: 'Notification permission was denied. Reminders remain disabled.'
	String get permissionDenied => 'Notification permission was denied. Reminders remain disabled.';
}

// Path: budgets
class Translations$budgets$en {
	Translations$budgets$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Budget name'
	String get budgetName => 'Budget name';

	/// en: 'Spending limit'
	String get spendingLimit => 'Spending limit';

	/// en: 'Period'
	String get period => 'Period';

	/// en: 'Reset day (1–31)'
	String get resetDay => 'Reset day (1–31)';

	/// en: 'Create Budget'
	String get createBudget => 'Create Budget';

	/// en: 'End Date'
	String get endDate => 'End Date';

	/// en: 'Budget Details'
	String get budgetDetails => 'Budget Details';

	/// en: 'Delete Budget'
	String get deleteBudget => 'Delete Budget';

	/// en: 'Are you sure you want to delete this budget? All related tracking history will be permanently deleted. This action cannot be undone.'
	String get areYouSureYouWantToDeleteThisBudgetAllRelatedTrackingHistoryWillBePermanentlyDeletedThisActionCannotBeUndone => 'Are you sure you want to delete this budget? All related tracking history will be permanently deleted. This action cannot be undone.';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Transactions'
	String get transactions => 'Transactions';

	/// en: 'Budgets'
	String get budgets => 'Budgets';

	/// en: 'All Budgets'
	String get allBudgets => 'All Budgets';

	/// en: 'e.g., Groceries, Entertainment'
	String get egGroceriesEntertainment => 'e.g., Groceries, Entertainment';

	/// en: 'e.g., 80'
	String get eg80 => 'e.g., 80';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Over limit'
	String get overLimit => 'Over limit';

	/// en: 'Remaining'
	String get remaining => 'Remaining';

	/// en: 'left'
	String get left => 'left';

	/// en: 'over'
	String get over => 'over';

	/// en: 'Total spent'
	String get totalSpent => 'Total spent';

	/// en: 'Total limit'
	String get totalLimit => 'Total limit';

	/// en: 'Select end date'
	String get selectEndDate => 'Select end date';

	/// en: 'No transactions found for this budget period.'
	String get noTransactionsFoundForThisBudgetPeriod => 'No transactions found for this budget period.';

	/// en: 'Transactions matching this budget will appear here.'
	String get budgetTransactionsSubtitle => 'Transactions matching this budget will appear here.';

	/// en: 'Add Budget'
	String get addBudget => 'Add Budget';

	/// en: 'Spent '
	String get spent => 'Spent ';

	/// en: 'No budgets yet'
	String get noBudgetsYet => 'No budgets yet';

	/// en: 'Set spending limits to track where your money goes each period.'
	String get setSpendingLimitsToTrackWhereYourMoneyGoesEachPeriod => 'Set spending limits to track where your money goes each period.';

	/// en: 'Budget Alert: {{name}}'
	String budgetAlert({required Object name}) => 'Budget Alert: ${name}';

	/// en: '{{percent}}% of '
	String percentOf({required Object percent}) => '${percent}% of ';

	/// en: '(one) {{{count}} budget} (other) {{{count}} budgets}'
	String budgetsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(count,
		one: '${count} budget',
		other: '${count} budgets',
	);

	/// en: 'Edit Budget'
	String get editBudget => 'Edit Budget';

	/// en: 'New Budget'
	String get newBudget => 'New Budget';

	/// en: 'Name cannot be empty'
	String get nameCannotBeEmpty => 'Name cannot be empty';

	/// en: 'Amount must be greater than 0'
	String get amountGreaterThanZero => 'Amount must be greater than 0';

	/// en: 'Alert threshold (%)'
	String get alertThresholdLabel => 'Alert threshold (%)';

	/// en: 'Scope'
	String get scope => 'Scope';

	/// en: 'Any category'
	String get anyCategory => 'Any category';

	/// en: 'Any account'
	String get anyAccount => 'Any account';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Weekly'
	String get periodWeekly => 'Weekly';

	/// en: 'Monthly'
	String get periodMonthly => 'Monthly';

	/// en: 'Yearly'
	String get periodYearly => 'Yearly';

	/// en: 'Custom'
	String get periodCustom => 'Custom';

	/// en: 'You have used {{percentage}}% of your {{name}} budget.'
	String budgetExceededAlert({required Object percentage, required Object name}) => 'You have used ${percentage}% of your ${name} budget.';
}

// Path: calendar
class Translations$calendar$en {
	Translations$calendar$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Spending Calendar'
	String get title => 'Spending Calendar';

	/// en: 'Total spending'
	String get totalSpending => 'Total spending';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Daily average'
	String get dailyAverage => 'Daily average';

	/// en: '{{count}} spending days'
	String spendingDays({required Object count}) => '${count} spending days';

	/// en: 'Less'
	String get less => 'Less';

	/// en: 'More'
	String get more => 'More';

	/// en: 'Scheduled'
	String get scheduled => 'Scheduled';

	/// en: 'No transactions'
	String get noTransactions => 'No transactions';

	/// en: 'Nothing recorded on {{date}}.'
	String nothingRecordedOn({required Object date}) => 'Nothing recorded on ${date}.';

	/// en: 'Recurring · {{period}}'
	String recurringLabel({required Object period}) => 'Recurring · ${period}';

	/// en: 'Debt payment due'
	String get debtDue => 'Debt payment due';

	/// en: 'Loan repayment due'
	String get loanDue => 'Loan repayment due';

	/// en: 'Spending Heatmap'
	String get heatmapTitle => 'Spending Heatmap';

	/// en: 'Last 12 months · tap a day for details'
	String get heatmapHint => 'Last 12 months · tap a day for details';

	/// en: 'Calendar'
	String get openCalendar => 'Calendar';
}

// Path: categories
class Translations$categories$en {
	Translations$categories$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Category Name'
	String get categoryName => 'Category Name';

	/// en: 'Icon'
	String get icon => 'Icon';

	/// en: 'Color'
	String get color => 'Color';

	/// en: 'No categories found.'
	String get noCategoriesFound => 'No categories found.';

	/// en: 'Subcategories'
	String get subcategories => 'Subcategories';

	/// en: 'Categories'
	String get categories => 'Categories';

	/// en: 'e.g., Food & Dining'
	String get egFoodDining => 'e.g., Food & Dining';

	/// en: 'Delete Category'
	String get deleteCategory => 'Delete Category';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Select Icon'
	String get selectIcon => 'Select Icon';

	/// en: 'Search icons...'
	String get searchIcons => 'Search icons...';

	/// en: 'No icons found'
	String get noIconsFound => 'No icons found';

	/// en: 'We couldn't find any icon matching "{{search}}".'
	String weCouldntFindAnyIconMatching({required Object search}) => 'We couldn\'t find any icon matching "${search}".';

	/// en: 'No subcategories yet'
	String get noSubcategoriesYet => 'No subcategories yet';

	/// en: 'No categories found'
	String get noCategoriesFound1 => 'No categories found';

	/// en: '{{count}} subcategories'
	String subcategoriesCount({required Object count}) => '${count} subcategories';

	/// en: 'Add Subcategory'
	String get addSubcategory => 'Add Subcategory';

	/// en: 'Add Category'
	String get addCategory => 'Add Category';

	/// en: 'Start tracking your spending by adding a category'
	String get emptyCategorySubtitle => 'Start tracking your spending by adding a category';

	/// en: 'Break down your category into smaller parts'
	String get emptySubcategorySubtitle => 'Break down your category into smaller parts';

	/// en: 'Save Sub Category'
	String get saveSubCategory => 'Save Sub Category';

	/// en: 'Save Category'
	String get saveCategory => 'Save Category';

	/// en: 'New Sub Category'
	String get newSubCategory => 'New Sub Category';

	/// en: 'New Category'
	String get newCategory => 'New Category';

	/// en: 'Edit Sub Category'
	String get editSubCategory => 'Edit Sub Category';

	/// en: 'Edit Category'
	String get editCategory => 'Edit Category';

	/// en: 'Are you sure you want to delete this category? Its {{count}} subcategor(ies) will become main categor(ies), and its own transactions will become uncategorized.'
	String deleteConfirmWithChildren({required Object count}) => 'Are you sure you want to delete this category? Its ${count} subcategor(ies) will become main categor(ies), and its own transactions will become uncategorized.';

	/// en: 'Are you sure you want to delete this category? All its transactions will become uncategorized.'
	String get deleteConfirmNoChildren => 'Are you sure you want to delete this category? All its transactions will become uncategorized.';
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'An error occurred'
	String get error => 'An error occurred';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'No data yet'
	String get empty => 'No data yet';

	/// en: 'This action cannot be undone.'
	String get cannotBeUndone => 'This action cannot be undone.';

	/// en: 'Please wait'
	String get pleaseWait => 'Please wait';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'Due today'
	String get dueToday => 'Due today';

	/// en: 'Overdue'
	String get overdue => 'Overdue';

	/// en: 'Uncategorized'
	String get uncategorized => 'Uncategorized';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'Not Set'
	String get notSet => 'Not Set';

	/// en: 'Undo'
	String get undo => 'Undo';
}

// Path: dashboard
class Translations$dashboard$en {
	Translations$dashboard$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview'
	String get overview => 'Overview';

	/// en: 'My Finances'
	String get myFinances => 'My Finances';

	/// en: 'Net Worth'
	String get netWorth => 'Net Worth';

	/// en: '{{count}} accounts'
	String accountsCount({required Object count}) => '${count} accounts';

	/// en: 'Assets'
	String get assets => 'Assets';

	/// en: 'Liabilities'
	String get liabilities => 'Liabilities';

	/// en: 'Budgets'
	String get budgets => 'Budgets';

	/// en: 'Categories'
	String get categories => 'Categories';

	/// en: 'Goals'
	String get goals => 'Goals';

	/// en: 'Debts'
	String get debts => 'Debts';

	/// en: 'Recurring'
	String get recurring => 'Recurring';

	/// en: 'Cash Flow'
	String get cashFlow => 'Cash Flow';

	/// en: 'Budget'
	String get budget => 'Budget';

	/// en: 'Needs (50%)'
	String get needs => 'Needs (50%)';

	/// en: 'Wants (30%)'
	String get wants => 'Wants (30%)';

	/// en: 'Savings (20%)'
	String get savings => 'Savings (20%)';

	/// en: 'saved'
	String get saved => 'saved';

	/// en: 'On track'
	String get onTrack => 'On track';

	/// en: 'Needs attention'
	String get needsAttention => 'Needs attention';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'No data'
	String get noData => 'No data';

	/// en: 'Spending Activity'
	String get spendingActivity => 'Spending Activity';

	/// en: 'Total'
	String get total => 'Total';

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'Budget/Day'
	String get budgetPerDay => 'Budget/Day';

	/// en: 'Today's Budget'
	String get todaysBudget => 'Today\'s Budget';

	/// en: 'Overbudget!'
	String get overbudget => 'Overbudget!';

	/// en: 'Set Daily Budget'
	String get setDailyBudget => 'Set Daily Budget';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'e.g. 100000'
	String get amountHint => 'e.g. 100000';

	/// en: 'Recent Transactions'
	String get recentTransactions => 'Recent Transactions';

	/// en: 'This month'
	String get thisMonth => 'This month';

	/// en: 'No recent transactions'
	String get noRecentTransactions => 'No recent transactions';

	/// en: 'Transactions you recently record will appear here.'
	String get recentTransactionsSubtitle => 'Transactions you recently record will appear here.';

	/// en: 'See All'
	String get seeAll => 'See All';

	/// en: 'Not set'
	String get notSet => 'Not set';

	late final Translations$dashboard$insight$en insight = Translations$dashboard$insight$en.internal(_root);
	late final Translations$dashboard$days$en days = Translations$dashboard$days$en.internal(_root);
}

// Path: debts
class Translations$debts$en {
	Translations$debts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add Repayment'
	String get addRepayment => 'Add Repayment';

	/// en: 'I Owe'
	String get iOwe => 'I Owe';

	/// en: 'They Owe'
	String get theyOwe => 'They Owe';

	/// en: 'Person name'
	String get personName => 'Person name';

	/// en: 'Principal amount'
	String get principalAmount => 'Principal amount';

	/// en: 'Transaction Binding'
	String get transactionBinding => 'Transaction Binding';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Add Record'
	String get addRecord => 'Add Record';

	/// en: 'Create Record'
	String get createRecord => 'Create Record';

	/// en: 'Debt Details'
	String get debtDetails => 'Debt Details';

	/// en: 'Repayment History'
	String get repaymentHistory => 'Repayment History';

	/// en: 'Debts & Loans'
	String get debtsLoans => 'Debts & Loans';

	/// en: 'Delete Debt'
	String get deleteDebt => 'Delete Debt';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Write-off Debt'
	String get writeoffDebt => 'Write-off Debt';

	/// en: 'Are you sure you want to write-off this debt? It will be marked as paid without affecting your wallet balances.'
	String get areYouSureYouWantToWriteoffThisDebtItWillBeMarkedAsPaidWithoutAffectingYourWalletBalances => 'Are you sure you want to write-off this debt? It will be marked as paid without affecting your wallet balances.';

	/// en: 'Write-off'
	String get writeoff => 'Write-off';

	/// en: 'e.g., John Doe'
	String get egJohnDoe => 'e.g., John Doe';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'e.g., Dinner last Friday'
	String get egDinnerLastFriday => 'e.g., Dinner last Friday';

	/// en: 'Select due date'
	String get selectDueDate => 'Select due date';

	/// en: 'Outstanding'
	String get outstanding => 'Outstanding';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Principal'
	String get principal => 'Principal';

	/// en: 'Action Denied'
	String get actionDenied => 'Action Denied';

	/// en: 'Payment amount cannot exceed the remaining debt.'
	String get paymentCannotExceedRemaining => 'Payment amount cannot exceed the remaining debt.';

	/// en: 'Add note'
	String get addNote => 'Add note';

	/// en: 'Pay in Full'
	String get payInFull => 'Pay in Full';

	/// en: 'remaining'
	String get remaining => 'remaining';

	/// en: 'Paid '
	String get paid1 => 'Paid ';

	/// en: 'Reminder {{type}}: {{name}}'
	String reminder({required Object type, required Object name}) => 'Reminder ${type}: ${name}';

	/// en: '{{type}} Due: {{name}}'
	String due({required Object type, required Object name}) => '${type} Due: ${name}';

	/// en: 'No history found for this {{type}}'
	String noHistoryFoundForThis({required Object type}) => 'No history found for this ${type}';

	/// en: 'Payment or installment records for this {{type}} will appear here.'
	String repaymentHistorySubtitle({required Object type}) => 'Payment or installment records for this ${type} will appear here.';

	/// en: 'Failed to load debts: {{error}}'
	String failedToLoadDebts({required Object error}) => 'Failed to load debts: ${error}';

	/// en: '{{percent}}% of '
	String percentOf({required Object percent}) => '${percent}% of ';

	/// en: '{{count}} settled'
	String settled({required Object count}) => '${count} settled';

	/// en: 'Payable'
	String get payable => 'Payable';

	/// en: 'Receivable'
	String get receivable => 'Receivable';

	/// en: 'No debts recorded'
	String get noDebtsRecorded => 'No debts recorded';

	/// en: 'No loans recorded'
	String get noLoansRecorded => 'No loans recorded';

	/// en: 'Track money you owe to others and easily log all your repayments here.'
	String get trackMoneyYouOweToOthersAndLogRepayments => 'Track money you owe to others and easily log all your repayments here.';

	/// en: 'Track money others owe you and easily log all your collections here.'
	String get trackMoneyOthersOweYouAndLogCollections => 'Track money others owe you and easily log all your collections here.';

	/// en: 'Edit Record'
	String get editRecord => 'Edit Record';

	/// en: 'New Record'
	String get newRecord => 'New Record';

	/// en: 'Person name cannot be empty'
	String get personNameCannotBeEmpty => 'Person name cannot be empty';

	/// en: 'Amount must be greater than 0'
	String get amountGreaterThanZero => 'Amount must be greater than 0';

	/// en: 'Please select a category and account'
	String get selectCategoryAndAccount => 'Please select a category and account';

	/// en: 'Select category'
	String get selectCategoryPrompt => 'Select category';

	/// en: 'Select account'
	String get selectAccountPrompt => 'Select account';

	/// en: 'Recording this debt adds money to the account (income transaction).'
	String get debtBindingHelp => 'Recording this debt adds money to the account (income transaction).';

	/// en: 'Recording this loan removes money from the account (expense transaction).'
	String get loanBindingHelp => 'Recording this loan removes money from the account (expense transaction).';

	/// en: 'Note'
	String get noteLabel => 'Note';

	/// en: 'Due Date'
	String get dueDateLabel => 'Due Date';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Are you sure you want to delete this {{type}}? Its record will be permanently deleted. This action cannot be undone.'
	String deleteConfirm({required Object type}) => 'Are you sure you want to delete this ${type}? Its record will be permanently deleted. This action cannot be undone.';

	/// en: '{{type}} Details'
	String debtDetailsTitle({required Object type}) => '${type} Details';

	/// en: 'Loan'
	String get debtTypeLoan => 'Loan';

	/// en: 'Debt'
	String get debtTypeDebt => 'Debt';

	/// en: '{{type}} of {{amount}} must be {{action}} {{when}}.'
	String reminderAlert({required Object type, required Object amount, required Object action, required Object when}) => '${type} of ${amount} must be ${action} ${when}.';

	/// en: '{{type}} of {{amount}} is overdue and must be {{action}} immediately.'
	String overdueAlert({required Object type, required Object amount, required Object action}) => '${type} of ${amount} is overdue and must be ${action} immediately.';

	/// en: 'collected'
	String get actionCollect => 'collected';

	/// en: 'paid'
	String get actionPay => 'paid';

	/// en: 'today'
	String get today => 'today';

	/// en: 'in {{days}} days'
	String inDays({required Object days}) => 'in ${days} days';

	/// en: '{{count}} owed'
	String owedCount({required Object count}) => '${count} owed';

	/// en: '{{count}} receivable'
	String receivableCount({required Object count}) => '${count} receivable';

	/// en: 'Disbursed amount'
	String get disbursedAmount => 'Disbursed amount';

	/// en: 'Lent amount'
	String get lentAmount => 'Lent amount';

	/// en: 'Total repayment'
	String get totalRepaymentAmount => 'Total repayment';

	/// en: 'Total receivable'
	String get totalReceivableAmount => 'Total receivable';

	/// en: 'Interest / Fee'
	String get interestFee => 'Interest / Fee';

	/// en: 'Initial cash amount transferred to or from your wallet.'
	String get disbursedAmountHelp => 'Initial cash amount transferred to or from your wallet.';

	/// en: 'Total repayment cannot be less than disbursed amount'
	String get totalAmountMustBeGreaterOrEqual => 'Total repayment cannot be less than disbursed amount';

	/// en: '{{type}}:'
	String disbursedAmountLabel({required Object type}) => '${type}:';

	/// en: 'Interest:'
	String get interestLabel => 'Interest:';

	/// en: 'Received'
	String get received => 'Received';

	/// en: 'Lent'
	String get lent => 'Lent';
}

// Path: goals
class Translations$goals$en {
	Translations$goals$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Goals'
	String get goals => 'Goals';

	/// en: 'Fulfill Goal (Spend)'
	String get fulfillGoal => 'Fulfill Goal (Spend)';

	/// en: 'Goal name'
	String get goalName => 'Goal name';

	/// en: 'Target amount'
	String get targetAmount => 'Target amount';

	/// en: 'Create Goal'
	String get createGoal => 'Create Goal';

	/// en: 'Error: {{error}}'
	String errorPrefix({required Object error}) => 'Error: ${error}';

	/// en: 'Goal Details'
	String get goalDetails => 'Goal Details';

	/// en: 'Transactions'
	String get transactions => 'Transactions';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Past'
	String get past => 'Past';

	/// en: 'Action Denied'
	String get actionDenied => 'Action Denied';

	/// en: 'Empty balance (transfer out) before deleting this Goal.'
	String get emptyBalanceBeforeDelete => 'Empty balance (transfer out) before deleting this Goal.';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Delete Goal'
	String get deleteGoal => 'Delete Goal';

	/// en: 'Are you sure you want to delete this goal? The associated pocket account and its history will also be removed. This action cannot be undone.'
	String get areYouSureYouWantToDeleteThisGoalTheAssociatedPocketAccountAndItsHistoryWillAlsoBeRemovedThisActionCannotBeUndone => 'Are you sure you want to delete this goal? The associated pocket account and its history will also be removed. This action cannot be undone.';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'e.g., Emergency Fund, New Laptop'
	String get egEmergencyFundNewLaptop => 'e.g., Emergency Fund, New Laptop';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Fully funded'
	String get fullyFunded => 'Fully funded';

	/// en: 'In progress'
	String get inProgress => 'In progress';

	/// en: 'Total Saved'
	String get totalSaved => 'Total Saved';

	/// en: 'Still needed'
	String get stillNeeded => 'Still needed';

	/// en: 'Total target'
	String get totalTarget => 'Total target';

	/// en: 'Select target date'
	String get selectTargetDate => 'Select target date';

	/// en: 'No transactions found for this goal.'
	String get noTransactionsFoundForThisGoal => 'No transactions found for this goal.';

	/// en: 'Transfers or savings recorded for this goal will appear here.'
	String get goalTransactionsSubtitle => 'Transfers or savings recorded for this goal will appear here.';

	/// en: 'Add Goal'
	String get addGoal => 'Add Goal';

	/// en: 'A dedicated Pocket account will be created automatically to track this goal.'
	String get aDedicatedPocketAccountWillBeCreatedAutomaticallyToTrackThisGoal => 'A dedicated Pocket account will be created automatically to track this goal.';

	/// en: 'saved'
	String get saved => 'saved';

	/// en: 'Needs '
	String get needs => 'Needs ';

	/// en: ' more'
	String get more => ' more';

	/// en: 'No goals yet'
	String get noGoalsYet => 'No goals yet';

	/// en: 'Set savings targets — a dedicated pocket is created automatically for each goal.'
	String get setSavingsTargetsADedicatedPocketIsCreatedAutomaticallyForEachGoal => 'Set savings targets — a dedicated pocket is created automatically for each goal.';

	/// en: '{{percent}}% of target'
	String percentOfTarget({required Object percent}) => '${percent}% of target';

	/// en: '{{count}} goal(s)'
	String goalsCount({required Object count}) => '${count} goal(s)';

	/// en: '{{count}} fully funded'
	String fullyFundedCount({required Object count}) => '${count} fully funded';

	/// en: 'No completed goals yet'
	String get noCompletedGoalsYet => 'No completed goals yet';

	/// en: 'Goals you complete will appear here.'
	String get completedGoalsWillAppearHere => 'Goals you complete will appear here.';

	/// en: 'Edit Goal'
	String get editGoal => 'Edit Goal';

	/// en: 'New Goal'
	String get newGoal => 'New Goal';

	/// en: 'Name cannot be empty'
	String get nameCannotBeEmpty => 'Name cannot be empty';

	/// en: 'Target amount must be greater than 0'
	String get targetAmountGreaterThanZero => 'Target amount must be greater than 0';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Target Date'
	String get targetDateLabel => 'Target Date';

	/// en: 'Active Goals'
	String get activeGoals => 'Active Goals';

	/// en: 'Completed Goals'
	String get completedGoals => 'Completed Goals';

	/// en: 'No active goals'
	String get noActiveGoalsYet => 'No active goals';

	/// en: 'Create a new goal to start saving for your next milestone.'
	String get noActiveGoalsSubtitle => 'Create a new goal to start saving for your next milestone.';

	/// en: 'Save in Account'
	String get saveInAccount => 'Save in Account';

	/// en: 'Select Account'
	String get selectAccount => 'Select Account';

	/// en: 'Please select an account'
	String get accountRequired => 'Please select an account';

	/// en: 'Stored in {{account}}'
	String storedIn({required Object account}) => 'Stored in ${account}';
}

// Path: icons
class Translations$icons$en {
	Translations$icons$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	Map<String, String> get aliases => {
		'wallet': 'wallet, money, cash, salary, pay, income, funds',
		'bank': 'bank, atm, account, checking, wire, branch',
		'credit_card': 'card, credit, debit, visa, mastercard, payment',
		'money': 'money, cash, salary, wage, dollar, income, earnings',
		'piggy_bank': 'savings, save, piggy bank, deposit, reserve',
		'coins': 'coins, change, cents, currency, cash',
		'currency_circle_dollar': 'dollar, currency, foreign exchange, forex',
		'vault': 'vault, safe, security, reserve, deposit',
		'chart_line_up': 'investment, stock, shares, trading, crypto, growth, profit',
		'chart_line_down': 'loss, decrease, decline, dip, expense',
		'chart_pie': 'budget, allocation, analytics, breakdown, pie chart',
		'chart_bar': 'report, stats, performance, analytics, bar chart',
		'receipt': 'receipt, bill, slip, voucher, proof',
		'invoice': 'invoice, billing, statement, payment request',
		'calculator': 'calculator, calculate, math, accounting, sum',
		'scales': 'tax, law, balance, justice, legal, compliance',
		'hand_coins': 'donation, charity, tip, alms, giving, offering',
		'trend_up': 'trend up, increase, profit, gain, rise',
		'trend_down': 'trend down, decrease, loss, drop, fall',
		'cardholder': 'cardholder, cards, pouch, wallet',
		'shopping_cart': 'cart, supermarket, grocery, shopping, mart',
		'hamburger': 'burger, fast food, meal, junk food, food',
		'coffee': 'coffee, cafe, starbucks, espresso, drink, beverage',
		'fork_knife': 'dining, restaurant, food, eat, meal, lunch, dinner',
		'pizza': 'pizza, fast food, food, snack, italian',
		'bowl_food': 'noodles, soup, ramen, rice, bowl, food, meal',
		'beer_bottle': 'beer, alcohol, beverage, drink, pub',
		'martini': 'cocktail, martini, bar, nightlife, drinks',
		'wine': 'wine, winery, alcohol, dinner, drink',
		'cooking_pot': 'cooking, cookware, kitchen, meal, stew',
		'carrot': 'vegetables, produce, market, fresh, vegan, healthy',
		'cake': 'cake, bakery, birthday, dessert, sweets, pastry',
		'ice_cream': 'ice cream, gelato, dessert, sweets, snack',
		'cookie': 'cookie, biscuit, snack, treats',
		'egg': 'egg, breakfast, grocery, cooking, farm',
		'fish_simple': 'fish, seafood, protein, market',
		'bag': 'shopping bag, store, retail, purchase, mall',
		'storefront': 'shop, store, market, boutique, retail, merchant',
		'basket': 'basket, grocery, shopping, market',
		'barcode': 'barcode, scan, price, item, product',
		'tag': 'discount, promo, sale, tag, deal, offer',
		'gift': 'gift, present, surprise, birthday, souvenir',
		'package': 'package, parcel, delivery, courier, shipment, order',
		't_shirt': 'clothing, clothes, t-shirt, shirt, fashion, apparel',
		'sneaker': 'shoes, sneakers, footwear, boots, fashion',
		'watch': 'watch, wristwatch, accessory, time, luxury',
		'sunglasses': 'sunglasses, glasses, shades, eyewear, accessory',
		'tote': 'tote bag, eco bag, shopping, purse',
		'handbag': 'handbag, purse, luxury bag, accessory',
		'crown': 'luxury, vip, premium, royalty, reward',
		'sparkle': 'beauty, clean, shine, sparkles, special',
		'car': 'car, automobile, vehicle, ride, drive',
		'car_profile': 'car, sedan, taxi, auto, vehicle',
		'airplane': 'airplane, flight, plane, airline, ticket, travel',
		'airplane_tilt': 'flight, travel, holiday, aviation',
		'airplane_takeoff': 'departure, takeoff, flight, travel, airport',
		'airplane_landing': 'arrival, landing, flight, return',
		'bicycle': 'bicycle, bike, cycling, ride',
		'bus': 'bus, public transport, transit, commute',
		'train': 'train, subway, railway, metro, transit',
		'taxi': 'taxi, cab, ride-hailing, uber, transport',
		'gas_pump': 'gas, fuel, petrol, oil, gasoline',
		'charging_station': 'electric vehicle, ev, charging, battery, electric',
		'map_pin': 'location, place, destination, gps, map',
		'globe': 'travel, worldwide, international, trip, foreign',
		'tent': 'camping, tent, outdoor, adventure, nature',
		'suitcase': 'luggage, baggage, vacation, trip, travel',
		'suitcase_rolling': 'suitcase, travel, suitcase with wheels, flight',
		'scooter': 'scooter, moped, ride, motor',
		'motorcycle': 'motorcycle, motorbike, bike, ride',
		'boat': 'boat, ferry, cruise, ship, sailing',
		'house': 'house, home, residence, property, housing',
		'house_line': 'neighborhood, residential, suburban, house',
		'building': 'building, office, commercial, city',
		'building_apartment': 'apartment, flat, condo, rent, lodging',
		'key': 'key, access, lock, security, home key',
		'lightning': 'electricity, power, utilities, electric bill, energy',
		'drop': 'water, utilities, water bill, aqua, liquid',
		'fire': 'gas, heating, lpg, energy, stove',
		'wifi_high': 'internet, wifi, broadband, network, connection',
		'plugs': 'appliances, electronics, power, plug',
		'television': 'tv, television, entertainment, screen, streaming',
		'armchair': 'furniture, sofa, chair, living room, decor',
		'bed': 'bed, mattress, hotel, bedroom, sleep',
		'wrench': 'tools, maintenance, repair, plumbing, service',
		'hammer': 'construction, renovation, DIY, tools, repair',
		'paint_roller': 'painting, renovation, decorating, home improvement',
		'toilet': 'toilet, bathroom, plumbing, restroom',
		'bathtub': 'bathtub, bath, spa, bathroom',
		'shower': 'shower, bathroom, water',
		'lightbulb': 'lighting, electricity, bulb, idea, utilities',
		'first_aid': 'first aid, emergency, medical, kit, clinic',
		'pill': 'medicine, medication, pharmacy, prescription, pills, drugs',
		'heart_beat': 'health, heartbeat, pulse, cardio, medical',
		'syringe': 'vaccine, injection, blood test, clinical, needle',
		'stethoscope': 'doctor, physician, consultation, hospital, checkup',
		'brain': 'mental health, psychology, therapy, neurology, brain',
		'baby': 'baby, child, toddler, infant, kids',
		'bandaids': 'bandage, wound, first aid, care',
		'thermometer': 'fever, temperature, sickness, medical',
		'wheelchair': 'disability, wheelchair, accessibility, care',
		'activity': 'activity, wellness, vitals, tracking, health',
		'tooth': 'dentist, dental, teeth, tooth, oral care',
		'shield_check': 'insurance, policy, security, guarantee, protection',
		'shield_plus': 'health insurance, medical protection, coverage',
		'barbell': 'gym, fitness, workout, weightlifting, exercise',
		'student': 'student, school, college, pupil, learner',
		'graduation_cap': 'graduation, degree, university, education, college',
		'book': 'book, reading, textbook, library',
		'book_open': 'study, learning, coursework, reading',
		'books': 'books, literature, library, bookstore, research',
		'exam': 'exam, test, quiz, grades, evaluation',
		'pencil': 'pencil, drawing, writing, sketch, stationary',
		'pen': 'pen, writing, signature, document, stationary',
		'chalkboard': 'classroom, board, teacher, lecture, school',
		'certificate': 'certificate, diploma, course, qualification, training',
		'backpack': 'backpack, school bag, bag, student',
		'ruler': 'ruler, measuring, stationary, architecture, scale',
		'game_controller': 'gaming, games, video games, playstation, xbox, steam',
		'film_strip': 'movie, cinema, film, theater, entertainment',
		'monitor_play': 'streaming, youtube, netflix, video, watch',
		'music_notes': 'music, song, audio, spotify, concert',
		'headphones': 'headphones, headset, audio, podcast, listening',
		'palette': 'art, painting, drawing, hobby, creativity',
		'heart': 'romance, love, partner, family, date',
		'smiley': 'fun, recreation, entertainment, happiness',
		'camera': 'photography, camera, photos, video, creative',
		'popcorn': 'cinema snack, popcorn, movies, theater',
		'ticket': 'ticket, admission, event, concert, show',
		'microphone': 'karaoke, singing, podcast, voice, mic',
		'radio': 'radio, broadcast, audio, news',
		'speaker_hifi': 'speaker, sound, audio system, hifi',
		'mask_happy': 'theater, drama, performing arts, culture',
		'volleyball': 'volleyball, sports, match, recreation',
		'basketball': 'basketball, nba, sports, court',
		'soccer_ball': 'soccer, football, sports, match',
		'laptop': 'laptop, computer, macbook, work, pc',
		'desktop': 'desktop, pc, computer, monitor, workstation',
		'device_mobile': 'phone, mobile, smartphone, cell, cellular',
		'devices': 'gadgets, electronics, hardware, devices',
		'briefcase': 'work, business, job, office, career, corporate',
		'pen_nib': 'design, graphic, vector, creative, art',
		'code': 'coding, software, programming, developer, tech',
		'folder': 'files, documents, folder, archive, records',
		'printer': 'printer, printing, copy, paper, documents',
		'mouse': 'mouse, computer accessories, pointer',
		'keyboard': 'keyboard, typing, input, computer',
		'hard_drives': 'storage, hard drive, backup, server, data',
		'cpu': 'processor, cpu, hardware, chip, computing',
		'headset': 'headset, customer service, calls, meeting, zoom',
		'handshake': 'deal, partnership, agreement, client, business',
		'users': 'family, team, people, group, community',
		'user': 'personal, profile, self, individual, account',
		'paw_print': 'pets, animals, veterinary, paw',
		'cat': 'cat, kitten, pet food, feline',
		'dog': 'dog, puppy, canine, pet food',
		'bird': 'bird, parrot, avian, pet',
		'fish': 'fish, aquarium, seafood, aquatic',
		'horse': 'horse, equestrian, riding',
		'shield_star': 'family protection, life insurance, guardian',
		'dots_three': 'more, options, other, miscellaneous, extra',
		'star': 'favorites, star, bookmark, special, rating',
		'asterisk': 'note, reference, asterisk, remark',
		'question': 'help, support, faq, question, inquiry',
		'info': 'information, details, about, notice',
		'bell': 'notification, alert, reminder, bell, chime',
		'calendar': 'calendar, date, schedule, event, deadline',
		'clock': 'time, clock, hour, timer, watch',
		'flag': 'goal, milestone, flag, priority, marker',
		'leaf': 'eco, nature, organic, plant, environment',
		'tree': 'trees, park, nature, landscape, outdoors',
		'umbrella': 'umbrella, rain, protection, monsoon, weather',
		'target': 'target, aim, goal, objective, target savings',
		'trophy': 'achievement, reward, win, success, trophy',
	};
}

// Path: lock
class Translations$lock$en {
	Translations$lock$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Confirm PIN'
	String get confirmPin => 'Confirm PIN';

	/// en: 'Create PIN'
	String get createPin => 'Create PIN';

	/// en: 'PINs do not match'
	String get pinsDoNotMatch => 'PINs do not match';

	/// en: 'Re-enter PIN'
	String get reenterPin => 'Re-enter PIN';

	/// en: 'Enter PIN for App Lock'
	String get enterPinAppLock => 'Enter PIN for App Lock';

	/// en: 'Incorrect PIN'
	String get incorrectPin => 'Incorrect PIN';

	/// en: 'Verify Identity'
	String get verifyIdentity => 'Verify Identity';

	/// en: 'Try again in {{seconds}} seconds'
	String retryInSeconds({required Object seconds}) => 'Try again in ${seconds} seconds';

	/// en: 'Setup PIN'
	String get setupPinTitle => 'Setup PIN';

	/// en: 'Please create a PIN first before enabling App Lock or Biometrics.'
	String get setupPinBody => 'Please create a PIN first before enabling App Lock or Biometrics.';

	/// en: 'Unlocked'
	String get unlocked => 'Unlocked';

	/// en: 'Enter 6-digit PIN'
	String get enter6DigitPin => 'Enter 6-digit PIN';

	/// en: 'Enter PIN'
	String get enterPin => 'Enter PIN';

	/// en: 'Invalid PIN'
	String get invalidPin => 'Invalid PIN';

	/// en: 'Too many attempts'
	String get tooManyAttempts => 'Too many attempts';

	/// en: 'Temporarily locked'
	String get temporarilyLocked => 'Temporarily locked';

	/// en: 'Authenticate to access Poka'
	String get authenticateReason => 'Authenticate to access Poka';
}

// Path: onboarding
class Translations$onboarding$en {
	Translations$onboarding$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Continue with selected currency'
	String get continueWithCurrency => 'Continue with selected currency';

	/// en: 'Choose Your Base Currency'
	String get chooseYourBaseCurrency => 'Choose Your Base Currency';

	/// en: 'This currency will be used for all accounts, pockets, and transactions. You can change this later in settings.'
	String get thisCurrencyWillBeUsedForAllAccountsPocketsAndTransactionsYouCanChangeThisLaterInSettings => 'This currency will be used for all accounts, pockets, and transactions. You can change this later in settings.';
}

// Path: recurring
class Translations$recurring$en {
	Translations$recurring$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add Schedule'
	String get addSchedule => 'Add Schedule';

	/// en: 'Transaction Details'
	String get transactionDetails => 'Transaction Details';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'Frequency'
	String get frequency => 'Frequency';

	/// en: 'Start Date'
	String get startDate => 'Start Date';

	/// en: 'Recurring'
	String get recurring => 'Recurring';

	/// en: 'Schedules'
	String get schedules => 'Schedules';

	/// en: 'Schedule Details'
	String get scheduleDetails => 'Schedule Details';

	/// en: 'Delete Schedule'
	String get deleteSchedule => 'Delete Schedule';

	/// en: 'Are you sure you want to delete this recurring schedule? Existing generated transactions will not be deleted.'
	String get areYouSureYouWantToDeleteThisRecurringScheduleExistingGeneratedTransactionsWillNotBeDeleted => 'Are you sure you want to delete this recurring schedule? Existing generated transactions will not be deleted.';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Trigger History'
	String get triggerHistory => 'Trigger History';

	/// en: 'Destination Account'
	String get destinationAccount => 'Destination Account';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'e.g., Netflix subscription'
	String get egNetflixSubscription => 'e.g., Netflix subscription';

	/// en: 'Select first due date'
	String get selectFirstDueDate => 'Select first due date';

	/// en: 'Est. Monthly Net'
	String get estMonthlyNet => 'Est. Monthly Net';

	/// en: 'Monthly In'
	String get monthlyIn => 'Monthly In';

	/// en: 'Monthly Out'
	String get monthlyOut => 'Monthly Out';

	/// en: 'No recurring transactions'
	String get noRecurringTransactions => 'No recurring transactions';

	/// en: 'Automate bills like subscriptions or salary. The app will record them on schedule.'
	String get automateBillsLikeSubscriptionsOrSalary => 'Automate bills like subscriptions or salary. The app will record them on schedule.';

	/// en: 'No history found for this schedule.'
	String get noHistoryFoundForThisSchedule => 'No history found for this schedule.';

	/// en: 'Transactions generated from this schedule will appear here.'
	String get scheduleHistorySubtitle => 'Transactions generated from this schedule will appear here.';

	/// en: 'Allocation'
	String get allocation => 'Allocation';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Paused'
	String get paused => 'Paused';

	/// en: 'Each time the app opens, overdue recurring transactions are automatically recorded in your ledger.'
	String get eachTimeTheAppOpensOverdueRecurringTransactionsAre => 'Each time the app opens, overdue recurring transactions are automatically recorded in your ledger.';

	/// en: '{{count}} schedules'
	String schedulesCount({required Object count}) => '${count} schedules';

	/// en: '{{count}} paused'
	String pausedCount({required Object count}) => '${count} paused';

	/// en: 'Edit Recurring'
	String get editRecurring => 'Edit Recurring';

	/// en: 'New Recurring'
	String get newRecurring => 'New Recurring';

	/// en: 'Must select an account'
	String get mustSelectAccount => 'Must select an account';

	/// en: 'Source Account'
	String get sourceAccount => 'Source Account';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Select account'
	String get selectAccountPrompt => 'Select account';

	/// en: 'Select destination'
	String get selectDestinationPrompt => 'Select destination';

	/// en: 'Select category (optional)'
	String get selectCategoryOptional => 'Select category (optional)';

	/// en: 'Note'
	String get noteLabel => 'Note';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Create Recurring'
	String get createRecurring => 'Create Recurring';

	/// en: 'Amount must be greater than 0'
	String get amountGreaterThanZero => 'Amount must be greater than 0';

	/// en: 'Must select a start date'
	String get mustSelectStartDate => 'Must select a start date';

	/// en: 'Daily'
	String get periodDaily => 'Daily';

	/// en: 'Weekly'
	String get periodWeekly => 'Weekly';

	/// en: 'Monthly'
	String get periodMonthly => 'Monthly';

	/// en: 'Yearly'
	String get periodYearly => 'Yearly';

	/// en: 'Will auto-generate transactions'
	String get autoGenerateActive => 'Will auto-generate transactions';

	/// en: 'Paused — no transactions will be generated'
	String get autoGeneratePaused => 'Paused — no transactions will be generated';

	/// en: 'Recurring Income'
	String get recurringIncome => 'Recurring Income';

	/// en: 'Recurring Expense'
	String get recurringExpense => 'Recurring Expense';

	/// en: 'Recurring Transfer'
	String get recurringTransfer => 'Recurring Transfer';

	/// en: 'Next: {{date}}'
	String nextDateLabel({required Object date}) => 'Next: ${date}';

	/// en: 'Next 7 days'
	String get next7Days => 'Next 7 days';

	/// en: 'Record'
	String get record => 'Record';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Recorded'
	String get occurrenceRecorded => 'Recorded';

	/// en: 'Skipped until {{date}}'
	String occurrenceSkipped({required Object date}) => 'Skipped until ${date}';

	/// en: 'Due tomorrow'
	String get dueTomorrow => 'Due tomorrow';
}

// Path: reports
class Translations$reports$en {
	Translations$reports$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reports'
	String get title => 'Reports';

	/// en: 'Financial Overview'
	String get overview => 'Financial Overview';

	/// en: 'Cashflow'
	String get tabCashflow => 'Cashflow';

	/// en: 'Budgets & Goals'
	String get tabBudgets => 'Budgets & Goals';

	/// en: 'Period'
	String get period => 'Period';

	/// en: 'This Month'
	String get thisMonth => 'This Month';

	/// en: 'Last Month'
	String get lastMonth => 'Last Month';

	/// en: '3 Months'
	String get last3Months => '3 Months';

	/// en: '6 Months'
	String get last6Months => '6 Months';

	/// en: 'Custom'
	String get custom => 'Custom';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'Net Savings'
	String get netSavings => 'Net Savings';

	/// en: 'Net Cash Flow'
	String get netCashflow => 'Net Cash Flow';

	/// en: 'Cash Flow'
	String get cashflow => 'Cash Flow';

	/// en: 'Savings Rate'
	String get savingsRate => 'Savings Rate';

	/// en: 'Top Categories'
	String get topCategories => 'Top Categories';

	/// en: 'Top Expenses'
	String get topExpenses => 'Top Expenses';

	/// en: 'Top Income'
	String get topIncome => 'Top Income';

	/// en: 'Monthly Trend'
	String get monthlyTrend => 'Monthly Trend';

	/// en: 'Income vs Expense Trend'
	String get cashflowTrend => 'Income vs Expense Trend';

	/// en: 'Budget Breakdown'
	String get budgetBreakdown => 'Budget Breakdown';

	/// en: 'Budget Utilization'
	String get budgetUtilization => 'Budget Utilization';

	/// en: 'Spending Allocation'
	String get spendingAllocation => 'Spending Allocation';

	/// en: 'No data for this period'
	String get noData => 'No data for this period';

	/// en: 'Record expense transactions to see your spending allocation.'
	String get noExpenseDataDesc => 'Record expense transactions to see your spending allocation.';

	/// en: 'No budgets configured'
	String get noBudgets => 'No budgets configured';

	/// en: 'Add budgets to track your spending limits'
	String get noBudgetsDesc => 'Add budgets to track your spending limits';

	/// en: 'On track'
	String get onTrack => 'On track';

	/// en: 'Needs attention'
	String get needsAttention => 'Needs attention';

	/// en: 'Over budget'
	String get overBudget => 'Over budget';

	/// en: 'Within limit'
	String get onBudget => 'Within limit';

	/// en: 'Needs'
	String get needs => 'Needs';

	/// en: 'Wants'
	String get wants => 'Wants';

	/// en: 'Savings'
	String get savings => 'Savings';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'Total'
	String get total => 'Total';

	/// en: 'Average'
	String get average => 'Average';

	/// en: 'Remaining'
	String get remaining => 'Remaining';

	/// en: 'Spent'
	String get spent => 'Spent';

	/// en: 'Limit'
	String get limit => 'Limit';

	/// en: '{{count}} transactions'
	String txCount({required Object count}) => '${count} transactions';

	/// en: 'Select Date Range'
	String get selectDateRange => 'Select Date Range';

	/// en: 'Apply'
	String get apply => 'Apply';

	/// en: 'From'
	String get from => 'From';

	/// en: 'To'
	String get to => 'To';

	/// en: 'vs {{period}}'
	String comparedTo({required Object period}) => 'vs ${period}';

	/// en: 'higher'
	String get higher => 'higher';

	/// en: 'lower'
	String get lower => 'lower';

	/// en: 'same as'
	String get same => 'same as';

	/// en: 'No change'
	String get noChange => 'No change';

	/// en: '50%'
	String get percent50 => '50%';

	/// en: '30%'
	String get percent30 => '30%';

	/// en: '20%'
	String get percent20 => '20%';

	/// en: '50/30/20'
	String get rule503020 => '50/30/20';

	/// en: 'last month'
	String get prevLastMonth => 'last month';

	/// en: 'prev month'
	String get prevMonth => 'prev month';

	/// en: 'prev 3 mo'
	String get prev3Months => 'prev 3 mo';

	/// en: 'prev 6 mo'
	String get prev6Months => 'prev 6 mo';

	/// en: 'prev period'
	String get prevPeriod => 'prev period';

	/// en: 'Export to Excel'
	String get exportExcel => 'Export to Excel';

	/// en: 'Excel exported successfully'
	String get exportExcelSuccess => 'Excel exported successfully';

	/// en: 'Failed to export Excel file'
	String get exportExcelError => 'Failed to export Excel file';
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Preferences'
	String get preferences => 'Preferences';

	/// en: 'Base Currency'
	String get baseCurrency => 'Base Currency';

	/// en: 'Theme'
	String get theme => 'Theme';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Number Format'
	String get numberFormat => 'Number Format';

	/// en: 'Select Number Format'
	String get selectNumberFormat => 'Select Number Format';

	/// en: 'App Default'
	String get formatSystem => 'App Default';

	/// en: '1.000.000,00'
	String get formatId => '1.000.000,00';

	/// en: '1,000,000.00'
	String get formatUs => '1,000,000.00';

	/// en: '1 000 000,00'
	String get formatFr => '1 000 000,00';

	/// en: 'System'
	String get system => 'System';

	/// en: 'English'
	String get english => 'English';

	/// en: 'Indonesia'
	String get indonesia => 'Indonesia';

	/// en: 'Bahasa Melayu'
	String get malay => 'Bahasa Melayu';

	/// en: 'Tiếng Việt'
	String get vietnam => 'Tiếng Việt';

	/// en: 'Russian'
	String get russian => 'Russian';

	/// en: 'Spanish'
	String get spanish => 'Spanish';

	/// en: 'Portuguese'
	String get portuguese => 'Portuguese';

	/// en: 'German'
	String get german => 'German';

	/// en: 'Security'
	String get security => 'Security';

	/// en: 'App Lock'
	String get appLock => 'App Lock';

	/// en: 'Protect app with PIN'
	String get appLockDesc => 'Protect app with PIN';

	/// en: 'Biometrics'
	String get biometrics => 'Biometrics';

	/// en: 'Use fingerprint to unlock'
	String get biometricsDesc => 'Use fingerprint to unlock';

	/// en: 'Data Management'
	String get dataManagement => 'Data Management';

	/// en: 'Backup & Restore'
	String get backupRestore => 'Backup & Restore';

	/// en: 'Save or restore your data'
	String get backupRestoreDesc => 'Save or restore your data';

	/// en: 'Clear Old Transactions'
	String get clearOld => 'Clear Old Transactions';

	/// en: 'Remove transactions older than 1 year'
	String get clearOldDesc => 'Remove transactions older than 1 year';

	/// en: 'Reset Data'
	String get resetData => 'Reset Data';

	/// en: 'Erase all app data locally'
	String get resetDataDesc => 'Erase all app data locally';

	/// en: 'Support'
	String get support => 'Support';

	/// en: 'FAQ'
	String get faq => 'FAQ';

	/// en: 'Frequently Asked Questions'
	String get faqDesc => 'Frequently Asked Questions';

	/// en: 'About Poka CE'
	String get about => 'About Poka CE';

	/// en: 'Version and legal information'
	String get aboutDesc => 'Version and legal information';

	/// en: 'Select Theme'
	String get selectTheme => 'Select Theme';

	/// en: 'Light'
	String get themeLight => 'Light';

	/// en: 'Dark'
	String get themeDark => 'Dark';

	/// en: 'Select Language'
	String get selectLanguage => 'Select Language';

	/// en: 'Old transactions cleared successfully'
	String get oldTransactionsCleared => 'Old transactions cleared successfully';

	/// en: 'App data reset successfully'
	String get appDataReset => 'App data reset successfully';

	/// en: 'Failed to export logs'
	String get failedToExportLogs => 'Failed to export logs';

	/// en: '{{remaining}} taps away from a surprise...'
	String easterEggRemaining({required Object remaining}) => '${remaining} taps away from a surprise...';

	/// en: '🎉 You found the easter egg!'
	String get easterEggFound => '🎉 You found the easter egg!';

	/// en: 'Select Currency'
	String get selectCurrency => 'Select Currency';

	/// en: 'Open Source Licenses'
	String get openSourceLicenses => 'Open Source Licenses';

	/// en: 'Check for Updates'
	String get checkForUpdates => 'Check for Updates';

	/// en: 'View latest releases on GitHub'
	String get viewLatestReleasesOnGithub => 'View latest releases on GitHub';

	/// en: 'Help & Issues'
	String get helpIssues => 'Help & Issues';

	/// en: 'Report bugs or request features'
	String get reportBugsOrRequestFeatures => 'Report bugs or request features';

	/// en: 'Legal'
	String get legal => 'Legal';

	/// en: 'Terms of Service'
	String get termsOfService => 'Terms of Service';

	/// en: 'Read our terms and conditions'
	String get readOurTermsAndConditions => 'Read our terms and conditions';

	/// en: 'Privacy Policy'
	String get privacyPolicy => 'Privacy Policy';

	/// en: 'Learn how we handle your data'
	String get learnHowWeHandleYourData => 'Learn how we handle your data';

	/// en: 'View third-party software licenses'
	String get viewThirdpartySoftwareLicenses => 'View third-party software licenses';

	/// en: 'Advanced'
	String get advanced => 'Advanced';

	/// en: 'Export Debug Logs'
	String get exportDebugLogs => 'Export Debug Logs';

	/// en: 'Share error logs for troubleshooting'
	String get shareErrorLogsForTroubleshooting => 'Share error logs for troubleshooting';

	/// en: 'Search...'
	String get search => 'Search...';

	/// en: 'Error loading content'
	String get errorLoadingContent => 'Error loading content';

	/// en: 'No licenses found'
	String get noLicensesFound => 'No licenses found';

	/// en: 'Poka CE'
	String get pokaCe => 'Poka CE';

	/// en: 'Community Edition'
	String get communityEdition => 'Community Edition';

	/// en: 'A free and open-source personal finance manager designed to help you track expenses, manage budgets, and monitor your accounts locally.'
	String get aboutDescription => 'A free and open-source personal finance manager designed to help you track expenses, manage budgets, and monitor your accounts locally.';

	/// en: '© 2026 POKA. All rights reserved.'
	String get copyright => '© 2026 POKA. All rights reserved.';

	/// en: 'No Results Found'
	String get noResultsFound => 'No Results Found';

	/// en: 'We couldn't find any currency matching "{{search}}".'
	String weCouldntFindAnyCurrencyMatching({required Object search}) => 'We couldn\'t find any currency matching "${search}".';

	/// en: 'Not Set'
	String get notSet => 'Not Set';

	/// en: 'Export to Excel'
	String get exportExcel => 'Export to Excel';

	/// en: 'Export transactions, accounts, and categories to .xlsx'
	String get exportExcelDesc => 'Export transactions, accounts, and categories to .xlsx';

	/// en: 'Excel exported successfully'
	String get exportExcelSuccess => 'Excel exported successfully';

	/// en: 'Failed to export Excel file'
	String get exportExcelError => 'Failed to export Excel file';

	/// en: 'Currency cannot be changed after transactions are recorded. Please reset data if you wish to change it.'
	String get currencyLockedToast => 'Currency cannot be changed after transactions are recorded. Please reset data if you wish to change it.';
}

// Path: shared
class Translations$shared$en {
	Translations$shared$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Authentication Required'
	String get authRequired => 'Authentication Required';

	/// en: 'Hex Color Code'
	String get hexColorCode => 'Hex Color Code';

	/// en: 'Apply'
	String get apply => 'Apply';

	/// en: 'Enter Amount'
	String get enterAmount => 'Enter Amount';

	/// en: 'Select Category'
	String get selectCategory => 'Select Category';

	/// en: 'e.g., FF5733'
	String get egFf5733 => 'e.g., FF5733';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'No categories available.'
	String get noCategoriesAvailable => 'No categories available.';

	/// en: 'No wallets found. Please create one first.'
	String get noWalletsFoundPleaseCreateOneFirst => 'No wallets found. Please create one first.';

	/// en: 'Balance: '
	String get balance => 'Balance: ';

	/// en: 'Optional'
	String get optional => 'Optional';

	/// en: 'Custom Color'
	String get customColor => 'Custom Color';

	/// en: 'Select Wallet'
	String get selectWallet => 'Select Wallet';
}

// Path: transactions
class Translations$transactions$en {
	Translations$transactions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search transactions...'
	String get searchTransactions => 'Search transactions...';

	/// en: 'Failed to load transactions'
	String get failedToLoad => 'Failed to load transactions';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Go to Today'
	String get goToToday => 'Go to Today';

	/// en: 'Add Item'
	String get addItem => 'Add Item';

	/// en: 'Save Itemized Receipt'
	String get saveSplitTransaction => 'Save Itemized Receipt';

	/// en: 'Transaction Type'
	String get transactionType => 'Transaction Type';

	/// en: 'Apply Filter'
	String get applyFilter => 'Apply Filter';

	/// en: 'No accounts available'
	String get noAccountsAvailable => 'No accounts available';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Transactions'
	String get transactions => 'Transactions';

	/// en: 'Itemized Receipt'
	String get splitTransaction => 'Itemized Receipt';

	/// en: 'From'
	String get from => 'From';

	/// en: 'To'
	String get to => 'To';

	/// en: '+/-'
	String get empty => '+/-';

	/// en: 'Filtered'
	String get filtered => 'Filtered';

	/// en: 'Net Balance'
	String get netBalance => 'Net Balance';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'Select Category'
	String get selectCategory => 'Select Category';

	/// en: 'Filter'
	String get filter => 'Filter';

	/// en: 'Back to today'
	String get backToToday => 'Back to today';

	/// en: 'Delete Transaction'
	String get deleteTransaction => 'Delete Transaction';

	/// en: 'Deleting this transaction will revert your account balance and budget to their previous state.'
	String get deleteTransactionWarning => 'Deleting this transaction will revert your account balance and budget to their previous state.';

	/// en: 'Out '
	String get out => 'Out ';

	/// en: 'No transactions'
	String get noTransactions => 'No transactions';

	/// en: 'Add note'
	String get addNote => 'Add note';

	/// en: 'No items yet'
	String get noItemsYet => 'No items yet';

	/// en: 'Tap "Add Item" to itemize this receipt across categories.'
	String get tapAddItemToBeginSplittingntheTransaction => 'Tap "Add Item" to itemize this receipt across categories.';

	/// en: 'Add at least one more item to save.'
	String get addAtLeastOneMoreItemToSave => 'Add at least one more item to save.';

	/// en: 'No Transactions'
	String get noTransactions1 => 'No Transactions';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'In '
	String get incoming => 'In ';

	/// en: 'Nothing recorded for {{period}}.'
	String nothingRecordedFor({required Object period}) => 'Nothing recorded for ${period}.';

	/// en: '{{count}} receipt items'
	String splitItems({required Object count}) => '${count} receipt items';

	/// en: '{{count}} item(s)'
	String itemsCount({required Object count}) => '${count} item(s)';

	/// en: '{{count}} transactions'
	String transactionsCount({required Object count}) => '${count} transactions';

	/// en: 'Edit Transaction'
	String get editTransaction => 'Edit Transaction';

	/// en: 'New Transaction'
	String get newTransaction => 'New Transaction';

	/// en: 'From Account'
	String get fromAccount => 'From Account';

	/// en: 'To Account'
	String get toAccount => 'To Account';

	/// en: 'Need'
	String get need => 'Need';

	/// en: 'Want'
	String get want => 'Want';

	/// en: 'Saving'
	String get saving => 'Saving';

	/// en: 'Add note...'
	String get addNoteEllipsis => 'Add note...';

	/// en: 'Edit Item'
	String get editItem => 'Edit Item';

	/// en: 'New Item'
	String get newItem => 'New Item';

	/// en: 'Day'
	String get viewModeDay => 'Day';

	/// en: 'Week'
	String get viewModeWeek => 'Week';

	/// en: 'Month'
	String get viewModeMonth => 'Month';

	/// en: 'Daily'
	String get viewModeDaily => 'Daily';

	/// en: 'Weekly'
	String get viewModeWeekly => 'Weekly';

	/// en: 'Monthly'
	String get viewModeMonthly => 'Monthly';

	/// en: 'Debt'
	String get debt => 'Debt';

	/// en: 'Recurring'
	String get recurring => 'Recurring';

	/// en: 'Transfer'
	String get transfer => 'Transfer';

	/// en: 'Week {{weekNum}} · {{date}}'
	String weekNumber({required Object weekNum, required Object date}) => 'Week ${weekNum} · ${date}';

	/// en: 'Insufficient Balance'
	String get insufficientBalance => 'Insufficient Balance';

	/// en: 'The amount ({{amount}}) exceeds the current balance in {{account}} ({{balance}}). Perhaps you forgot to record income first?'
	String insufficientBalanceWarning({required Object amount, required Object account, required Object balance}) => 'The amount (${amount}) exceeds the current balance in ${account} (${balance}). Perhaps you forgot to record income first?';

	/// en: 'Your account balance will become negative if you proceed.'
	String get insufficientBalanceConsequence => 'Your account balance will become negative if you proceed.';

	/// en: 'Continue Anyway'
	String get continueAnyway => 'Continue Anyway';

	/// en: 'Check Again'
	String get checkAgain => 'Check Again';

	/// en: 'Transaction deleted'
	String get transactionDeleted => 'Transaction deleted';

	/// en: 'Transaction restored'
	String get transactionRestored => 'Transaction restored';

	/// en: 'Allocation'
	String get allocation => 'Allocation';

	/// en: 'Record again'
	String get recordAgain => 'Record again';
}

// Path: app.nav
class Translations$app$nav$en {
	Translations$app$nav$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Transactions'
	String get transactions => 'Transactions';

	/// en: 'Reports'
	String get reports => 'Reports';

	/// en: 'Accounts'
	String get accounts => 'Accounts';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: dashboard.insight
class Translations$dashboard$insight$en {
	Translations$dashboard$insight$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No data this month to analyze.'
	String get noData => 'No data this month to analyze.';

	/// en: 'this month is'
	String get thisMonth => 'this month is';

	/// en: 'up'
	String get up => 'up';

	/// en: 'down'
	String get down => 'down';

	/// en: 'same as'
	String get same => 'same as';

	/// en: 'from last month.'
	String get fromLastMonth => 'from last month.';
}

// Path: dashboard.days
class Translations$dashboard$days$en {
	Translations$dashboard$days$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mon'
	String get mon => 'Mon';

	/// en: 'Tue'
	String get tue => 'Tue';

	/// en: 'Wed'
	String get wed => 'Wed';

	/// en: 'Thu'
	String get thu => 'Thu';

	/// en: 'Fri'
	String get fri => 'Fri';

	/// en: 'Sat'
	String get sat => 'Sat';

	/// en: 'Sun'
	String get sun => 'Sun';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'accounts.accountName' => 'Account Name',
			'accounts.pocketName' => 'Pocket Name',
			'accounts.initialBalance' => 'Initial Balance',
			'accounts.icon' => 'Icon',
			'accounts.color' => 'Color',
			'accounts.assets' => 'Assets',
			'accounts.liability' => 'Liability',
			'accounts.income' => 'Income',
			'accounts.expense' => 'Expense',
			'accounts.balance' => 'Balance',
			'accounts.walletsPockets' => 'Wallets & Pockets',
			'accounts.accounts' => 'Accounts',
			'accounts.mainAccounts' => 'Main Accounts',
			'accounts.deleteAccount' => 'Delete Account',
			'accounts.deleteAccountWarning' => 'Delete this account, its pockets and all their transactions? Balances of your other accounts stay the same. This cannot be undone.',
			'accounts.delete' => 'Delete',
			'accounts.account' => 'Account',
			'accounts.totalBalance' => 'Total Balance',
			'accounts.pockets' => 'Pockets',
			'accounts.deletePocket' => 'Delete Pocket',
			'accounts.cannotDeleteMainPocket' => 'Main pocket cannot be deleted',
			'accounts.mainPocket' => 'Main',
			'accounts.deletePocketWarning' => 'Delete this pocket and all its transactions? Balances of your other accounts stay the same. This cannot be undone.',
			'accounts.nameCannotBeEmpty' => 'Name cannot be empty',
			'accounts.egMainWallet' => 'e.g., Main Wallet',
			'accounts.egPocket' => 'e.g., Groceries, Holiday',
			'accounts.selectIcon' => 'Select Icon',
			'accounts.allowedCategories' => 'Allowed Categories',
			'accounts.transactions' => 'Transactions',
			'accounts.editAccount' => 'Edit Account',
			'accounts.editPocket' => 'Edit Pocket',
			'accounts.updateNameIconOrColor' => 'Update name, icon, or color',
			'accounts.permanentlyRemoveThisAccount' => 'Permanently remove this account',
			'accounts.seeAll' => 'See All',
			'accounts.noTransactionsYet' => 'No transactions yet',
			'accounts.accountTransactionsSubtitle' => 'Transactions recorded in this account will appear here.',
			'accounts.pocketTransactionsSubtitle' => 'Transactions recorded in this pocket will appear here.',
			'accounts.addAccount' => 'Add Account',
			'accounts.noAccountsFound' => 'No accounts found.',
			'accounts.addPocket' => 'Add Pocket',
			'accounts.noPocketsYet' => 'No pockets yet',
			'accounts.pocketsHelpYouSplitYourWalletIntoCategories' => 'Pockets help you split your wallet into categories. Your current balance will move to a "Main" pocket automatically.',
			'accounts.activeAccount' => 'Active Account',
			'accounts.inactiveAccountsWillBeHidden' => 'Inactive accounts will be hidden',
			'accounts.noCategoriesAvailable' => 'No categories available.',
			'accounts.noAccountsFound1' => 'No accounts found',
			'accounts.subcategoriesCount' => ({required Object count}) => '${count} subcategor(ies)',
			'accounts.pocketsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(count, one: '1 pocket', other: '${count} pockets', ), 
			'accounts.totalActiveAccounts' => 'Total Active Accounts',
			'accounts.noAccountsYet' => 'No Accounts Yet',
			'accounts.tapTheButtonBelowToAddYourFirstAccount' => 'Tap the button below to add your first account',
			'accounts.allCategoriesAllowed' => 'All categories allowed',
			'accounts.categoriesSelected' => ({required Object count}) => '${count} categories selected',
			'accounts.ratioOfAccount' => ({required Object percent}) => '${percent}% of account',
			'accounts.noMainAccountsYet' => 'No main accounts yet.',
			'accounts.percentOfAssets' => ({required Object percent}) => '${percent}% of assets',
			'accounts.recentTransactions' => 'Recent Transactions',
			'accounts.recentTransactionsCount' => ({required Object count}) => 'Recent Transactions (${count})',
			'accounts.reconcileBalance' => 'Reconcile Balance',
			'accounts.reconcileBalanceSubtitle' => 'Align app balance with real account balance',
			'accounts.currentBalanceInPoka' => 'Balance in Poka',
			'accounts.actualBalance' => 'Actual Balance',
			'accounts.difference' => 'Difference',
			'accounts.adjustmentExpense' => 'Adjustment (Expense)',
			'accounts.adjustmentIncome' => 'Adjustment (Income)',
			'accounts.balanceAdjustment' => 'Balance Adjustment',
			'accounts.saveAdjustment' => 'Save Adjustment',
			'accounts.balancesMatch' => 'Balances match, no adjustment needed',
			'accounts.noteOptional' => 'Note (Optional)',
			'accounts.reconcileAccount' => 'Reconcile Account Balance',
			'app.name' => 'Poka',
			'app.tagline' => 'Your personal finance companion',
			'app.nav.home' => 'Home',
			'app.nav.transactions' => 'Transactions',
			'app.nav.reports' => 'Reports',
			'app.nav.accounts' => 'Accounts',
			'app.nav.settings' => 'Settings',
			'app.termsOfService' => 'Terms of Service',
			'app.privacyPolicy' => 'Privacy Policy',
			'backup.title' => 'Backup & Restore',
			'backup.backupAction' => 'Backup',
			'backup.restoreAction' => 'Restore',
			'backup.password' => 'Password',
			'backup.confirmPassword' => 'Confirm Password',
			'backup.passwordsDoNotMatch' => 'Passwords do not match',
			'backup.backupSuccess' => 'Backup successful',
			'backup.restoreSuccess' => 'Restore successful',
			'backup.incorrectPassword' => 'Incorrect password or corrupted file',
			'backup.enterPasswordToEncrypt' => 'Enter password to encrypt backup',
			'backup.enterPasswordToDecrypt' => 'Enter password to decrypt backup',
			'backup.pleaseRestart' => 'Please restart the app to apply changes.',
			'backup.passwordRequired' => 'Password is required',
			'backup.reminder' => 'Backup Reminder',
			'backup.reminderDesc' => 'Periodically remind you to back up your data',
			'backup.reminderOff' => 'Off',
			'backup.reminderWeekly' => 'Weekly',
			'backup.reminderMonthly' => 'Monthly',
			'backup.reminderNotificationTitle' => 'Time to Back Up Your Data',
			'backup.reminderNotificationBody' => 'It has been a while since your last backup. Keep your financial data safe by creating a backup now.',
			'backup.reminderSaved' => 'Backup reminder updated',
			'backup.restoreWarningDesc' => 'Restoring will replace all current data with the data from the selected backup file. Any unbacked-up changes will be lost. Do you want to proceed?',
			'backup.sendTestNotification' => 'Send Test Notification',
			'backup.testNotificationSent' => 'Test reminder notification sent',
			'backup.permissionRationaleTitle' => 'Local Backup Reminder',
			'backup.permissionRationaleDesc' => 'Poka needs notification permission to remind you to back up your data periodically. Reminders run completely offline on your device with zero tracking or analytics.',
			'backup.allowNotifications' => 'Allow Notifications',
			'backup.permissionDenied' => 'Notification permission was denied. Reminders remain disabled.',
			'budgets.budgetName' => 'Budget name',
			'budgets.spendingLimit' => 'Spending limit',
			'budgets.period' => 'Period',
			'budgets.resetDay' => 'Reset day (1–31)',
			'budgets.createBudget' => 'Create Budget',
			'budgets.endDate' => 'End Date',
			'budgets.budgetDetails' => 'Budget Details',
			'budgets.deleteBudget' => 'Delete Budget',
			'budgets.areYouSureYouWantToDeleteThisBudgetAllRelatedTrackingHistoryWillBePermanentlyDeletedThisActionCannotBeUndone' => 'Are you sure you want to delete this budget? All related tracking history will be permanently deleted. This action cannot be undone.',
			'budgets.delete' => 'Delete',
			'budgets.transactions' => 'Transactions',
			'budgets.budgets' => 'Budgets',
			'budgets.allBudgets' => 'All Budgets',
			'budgets.egGroceriesEntertainment' => 'e.g., Groceries, Entertainment',
			'budgets.eg80' => 'e.g., 80',
			'budgets.category' => 'Category',
			'budgets.account' => 'Account',
			'budgets.overLimit' => 'Over limit',
			'budgets.remaining' => 'Remaining',
			'budgets.left' => 'left',
			'budgets.over' => 'over',
			'budgets.totalSpent' => 'Total spent',
			'budgets.totalLimit' => 'Total limit',
			'budgets.selectEndDate' => 'Select end date',
			'budgets.noTransactionsFoundForThisBudgetPeriod' => 'No transactions found for this budget period.',
			'budgets.budgetTransactionsSubtitle' => 'Transactions matching this budget will appear here.',
			'budgets.addBudget' => 'Add Budget',
			'budgets.spent' => 'Spent ',
			'budgets.noBudgetsYet' => 'No budgets yet',
			'budgets.setSpendingLimitsToTrackWhereYourMoneyGoesEachPeriod' => 'Set spending limits to track where your money goes each period.',
			'budgets.budgetAlert' => ({required Object name}) => 'Budget Alert: ${name}',
			'budgets.percentOf' => ({required Object percent}) => '${percent}% of ',
			'budgets.budgetsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(count, one: '${count} budget', other: '${count} budgets', ), 
			'budgets.editBudget' => 'Edit Budget',
			'budgets.newBudget' => 'New Budget',
			'budgets.nameCannotBeEmpty' => 'Name cannot be empty',
			'budgets.amountGreaterThanZero' => 'Amount must be greater than 0',
			'budgets.alertThresholdLabel' => 'Alert threshold (%)',
			'budgets.scope' => 'Scope',
			'budgets.anyCategory' => 'Any category',
			'budgets.anyAccount' => 'Any account',
			'budgets.saveChanges' => 'Save Changes',
			'budgets.periodWeekly' => 'Weekly',
			'budgets.periodMonthly' => 'Monthly',
			'budgets.periodYearly' => 'Yearly',
			'budgets.periodCustom' => 'Custom',
			'budgets.budgetExceededAlert' => ({required Object percentage, required Object name}) => 'You have used ${percentage}% of your ${name} budget.',
			'calendar.title' => 'Spending Calendar',
			'calendar.totalSpending' => 'Total spending',
			'calendar.income' => 'Income',
			'calendar.dailyAverage' => 'Daily average',
			'calendar.spendingDays' => ({required Object count}) => '${count} spending days',
			'calendar.less' => 'Less',
			'calendar.more' => 'More',
			'calendar.scheduled' => 'Scheduled',
			'calendar.noTransactions' => 'No transactions',
			'calendar.nothingRecordedOn' => ({required Object date}) => 'Nothing recorded on ${date}.',
			'calendar.recurringLabel' => ({required Object period}) => 'Recurring · ${period}',
			'calendar.debtDue' => 'Debt payment due',
			'calendar.loanDue' => 'Loan repayment due',
			'calendar.heatmapTitle' => 'Spending Heatmap',
			'calendar.heatmapHint' => 'Last 12 months · tap a day for details',
			'calendar.openCalendar' => 'Calendar',
			'categories.expense' => 'Expense',
			'categories.income' => 'Income',
			'categories.categoryName' => 'Category Name',
			'categories.icon' => 'Icon',
			'categories.color' => 'Color',
			'categories.noCategoriesFound' => 'No categories found.',
			'categories.subcategories' => 'Subcategories',
			'categories.categories' => 'Categories',
			'categories.egFoodDining' => 'e.g., Food & Dining',
			'categories.deleteCategory' => 'Delete Category',
			'categories.delete' => 'Delete',
			'categories.selectIcon' => 'Select Icon',
			'categories.searchIcons' => 'Search icons...',
			'categories.noIconsFound' => 'No icons found',
			'categories.weCouldntFindAnyIconMatching' => ({required Object search}) => 'We couldn\'t find any icon matching "${search}".',
			'categories.noSubcategoriesYet' => 'No subcategories yet',
			'categories.noCategoriesFound1' => 'No categories found',
			'categories.subcategoriesCount' => ({required Object count}) => '${count} subcategories',
			'categories.addSubcategory' => 'Add Subcategory',
			'categories.addCategory' => 'Add Category',
			'categories.emptyCategorySubtitle' => 'Start tracking your spending by adding a category',
			'categories.emptySubcategorySubtitle' => 'Break down your category into smaller parts',
			'categories.saveSubCategory' => 'Save Sub Category',
			'categories.saveCategory' => 'Save Category',
			'categories.newSubCategory' => 'New Sub Category',
			'categories.newCategory' => 'New Category',
			'categories.editSubCategory' => 'Edit Sub Category',
			'categories.editCategory' => 'Edit Category',
			'categories.deleteConfirmWithChildren' => ({required Object count}) => 'Are you sure you want to delete this category? Its ${count} subcategor(ies) will become main categor(ies), and its own transactions will become uncategorized.',
			'categories.deleteConfirmNoChildren' => 'Are you sure you want to delete this category? All its transactions will become uncategorized.',
			'common.save' => 'Save',
			'common.cancel' => 'Cancel',
			'common.delete' => 'Delete',
			'common.edit' => 'Edit',
			'common.confirm' => 'Confirm',
			'common.back' => 'Back',
			'common.loading' => 'Loading...',
			'common.error' => 'An error occurred',
			'common.retry' => 'Retry',
			'common.empty' => 'No data yet',
			'common.cannotBeUndone' => 'This action cannot be undone.',
			'common.pleaseWait' => 'Please wait',
			'common.today' => 'Today',
			'common.yesterday' => 'Yesterday',
			'common.dueToday' => 'Due today',
			'common.overdue' => 'Overdue',
			'common.uncategorized' => 'Uncategorized',
			'common.unknown' => 'Unknown',
			'common.notSet' => 'Not Set',
			'common.undo' => 'Undo',
			'dashboard.overview' => 'Overview',
			'dashboard.myFinances' => 'My Finances',
			'dashboard.netWorth' => 'Net Worth',
			'dashboard.accountsCount' => ({required Object count}) => '${count} accounts',
			'dashboard.assets' => 'Assets',
			'dashboard.liabilities' => 'Liabilities',
			'dashboard.budgets' => 'Budgets',
			'dashboard.categories' => 'Categories',
			'dashboard.goals' => 'Goals',
			'dashboard.debts' => 'Debts',
			'dashboard.recurring' => 'Recurring',
			'dashboard.cashFlow' => 'Cash Flow',
			'dashboard.budget' => 'Budget',
			'dashboard.needs' => 'Needs (50%)',
			'dashboard.wants' => 'Wants (30%)',
			'dashboard.savings' => 'Savings (20%)',
			'dashboard.saved' => 'saved',
			'dashboard.onTrack' => 'On track',
			'dashboard.needsAttention' => 'Needs attention',
			'dashboard.income' => 'Income',
			'dashboard.expense' => 'Expense',
			'dashboard.other' => 'Other',
			'dashboard.noData' => 'No data',
			'dashboard.spendingActivity' => 'Spending Activity',
			'dashboard.total' => 'Total',
			'dashboard.average' => 'Average',
			'dashboard.budgetPerDay' => 'Budget/Day',
			'dashboard.todaysBudget' => 'Today\'s Budget',
			'dashboard.overbudget' => 'Overbudget!',
			'dashboard.setDailyBudget' => 'Set Daily Budget',
			'dashboard.amount' => 'Amount',
			'dashboard.amountHint' => 'e.g. 100000',
			'dashboard.recentTransactions' => 'Recent Transactions',
			'dashboard.thisMonth' => 'This month',
			'dashboard.noRecentTransactions' => 'No recent transactions',
			'dashboard.recentTransactionsSubtitle' => 'Transactions you recently record will appear here.',
			'dashboard.seeAll' => 'See All',
			'dashboard.notSet' => 'Not set',
			'dashboard.insight.noData' => 'No data this month to analyze.',
			'dashboard.insight.thisMonth' => 'this month is',
			'dashboard.insight.up' => 'up',
			'dashboard.insight.down' => 'down',
			'dashboard.insight.same' => 'same as',
			'dashboard.insight.fromLastMonth' => 'from last month.',
			'dashboard.days.mon' => 'Mon',
			'dashboard.days.tue' => 'Tue',
			'dashboard.days.wed' => 'Wed',
			'dashboard.days.thu' => 'Thu',
			'dashboard.days.fri' => 'Fri',
			'dashboard.days.sat' => 'Sat',
			'dashboard.days.sun' => 'Sun',
			'debts.addRepayment' => 'Add Repayment',
			'debts.iOwe' => 'I Owe',
			'debts.theyOwe' => 'They Owe',
			'debts.personName' => 'Person name',
			'debts.principalAmount' => 'Principal amount',
			'debts.transactionBinding' => 'Transaction Binding',
			'debts.cancel' => 'Cancel',
			'debts.save' => 'Save',
			'debts.ok' => 'OK',
			'debts.addRecord' => 'Add Record',
			'debts.createRecord' => 'Create Record',
			'debts.debtDetails' => 'Debt Details',
			'debts.repaymentHistory' => 'Repayment History',
			'debts.debtsLoans' => 'Debts & Loans',
			'debts.deleteDebt' => 'Delete Debt',
			'debts.delete' => 'Delete',
			'debts.writeoffDebt' => 'Write-off Debt',
			'debts.areYouSureYouWantToWriteoffThisDebtItWillBeMarkedAsPaidWithoutAffectingYourWalletBalances' => 'Are you sure you want to write-off this debt? It will be marked as paid without affecting your wallet balances.',
			'debts.writeoff' => 'Write-off',
			'debts.egJohnDoe' => 'e.g., John Doe',
			'debts.category' => 'Category',
			'debts.account' => 'Account',
			'debts.egDinnerLastFriday' => 'e.g., Dinner last Friday',
			'debts.selectDueDate' => 'Select due date',
			'debts.outstanding' => 'Outstanding',
			'debts.paid' => 'Paid',
			'debts.active' => 'Active',
			'debts.principal' => 'Principal',
			'debts.actionDenied' => 'Action Denied',
			'debts.paymentCannotExceedRemaining' => 'Payment amount cannot exceed the remaining debt.',
			'debts.addNote' => 'Add note',
			'debts.payInFull' => 'Pay in Full',
			'debts.remaining' => 'remaining',
			'debts.paid1' => 'Paid ',
			'debts.reminder' => ({required Object type, required Object name}) => 'Reminder ${type}: ${name}',
			'debts.due' => ({required Object type, required Object name}) => '${type} Due: ${name}',
			'debts.noHistoryFoundForThis' => ({required Object type}) => 'No history found for this ${type}',
			'debts.repaymentHistorySubtitle' => ({required Object type}) => 'Payment or installment records for this ${type} will appear here.',
			'debts.failedToLoadDebts' => ({required Object error}) => 'Failed to load debts: ${error}',
			'debts.percentOf' => ({required Object percent}) => '${percent}% of ',
			'debts.settled' => ({required Object count}) => '${count} settled',
			'debts.payable' => 'Payable',
			'debts.receivable' => 'Receivable',
			'debts.noDebtsRecorded' => 'No debts recorded',
			'debts.noLoansRecorded' => 'No loans recorded',
			'debts.trackMoneyYouOweToOthersAndLogRepayments' => 'Track money you owe to others and easily log all your repayments here.',
			'debts.trackMoneyOthersOweYouAndLogCollections' => 'Track money others owe you and easily log all your collections here.',
			'debts.editRecord' => 'Edit Record',
			'debts.newRecord' => 'New Record',
			'debts.personNameCannotBeEmpty' => 'Person name cannot be empty',
			'debts.amountGreaterThanZero' => 'Amount must be greater than 0',
			'debts.selectCategoryAndAccount' => 'Please select a category and account',
			'debts.selectCategoryPrompt' => 'Select category',
			'debts.selectAccountPrompt' => 'Select account',
			'debts.debtBindingHelp' => 'Recording this debt adds money to the account (income transaction).',
			'debts.loanBindingHelp' => 'Recording this loan removes money from the account (expense transaction).',
			'debts.noteLabel' => 'Note',
			'debts.dueDateLabel' => 'Due Date',
			'debts.saveChanges' => 'Save Changes',
			'debts.deleteConfirm' => ({required Object type}) => 'Are you sure you want to delete this ${type}? Its record will be permanently deleted. This action cannot be undone.',
			'debts.debtDetailsTitle' => ({required Object type}) => '${type} Details',
			'debts.debtTypeLoan' => 'Loan',
			'debts.debtTypeDebt' => 'Debt',
			'debts.reminderAlert' => ({required Object type, required Object amount, required Object action, required Object when}) => '${type} of ${amount} must be ${action} ${when}.',
			'debts.overdueAlert' => ({required Object type, required Object amount, required Object action}) => '${type} of ${amount} is overdue and must be ${action} immediately.',
			'debts.actionCollect' => 'collected',
			'debts.actionPay' => 'paid',
			'debts.today' => 'today',
			'debts.inDays' => ({required Object days}) => 'in ${days} days',
			'debts.owedCount' => ({required Object count}) => '${count} owed',
			'debts.receivableCount' => ({required Object count}) => '${count} receivable',
			'debts.disbursedAmount' => 'Disbursed amount',
			'debts.lentAmount' => 'Lent amount',
			'debts.totalRepaymentAmount' => 'Total repayment',
			'debts.totalReceivableAmount' => 'Total receivable',
			'debts.interestFee' => 'Interest / Fee',
			'debts.disbursedAmountHelp' => 'Initial cash amount transferred to or from your wallet.',
			'debts.totalAmountMustBeGreaterOrEqual' => 'Total repayment cannot be less than disbursed amount',
			'debts.disbursedAmountLabel' => ({required Object type}) => '${type}:',
			'debts.interestLabel' => 'Interest:',
			'debts.received' => 'Received',
			'debts.lent' => 'Lent',
			'error.generic' => 'An unexpected error occurred',
			'error.network' => 'Please check your connection and try again',
			'error.database' => 'Failed to access local data',
			'goals.goals' => 'Goals',
			'goals.fulfillGoal' => 'Fulfill Goal (Spend)',
			'goals.goalName' => 'Goal name',
			'goals.targetAmount' => 'Target amount',
			'goals.createGoal' => 'Create Goal',
			'goals.errorPrefix' => ({required Object error}) => 'Error: ${error}',
			'goals.goalDetails' => 'Goal Details',
			'goals.transactions' => 'Transactions',
			'goals.active' => 'Active',
			'goals.past' => 'Past',
			'goals.actionDenied' => 'Action Denied',
			'goals.emptyBalanceBeforeDelete' => 'Empty balance (transfer out) before deleting this Goal.',
			'goals.ok' => 'OK',
			'goals.deleteGoal' => 'Delete Goal',
			'goals.areYouSureYouWantToDeleteThisGoalTheAssociatedPocketAccountAndItsHistoryWillAlsoBeRemovedThisActionCannotBeUndone' => 'Are you sure you want to delete this goal? The associated pocket account and its history will also be removed. This action cannot be undone.',
			'goals.delete' => 'Delete',
			'goals.egEmergencyFundNewLaptop' => 'e.g., Emergency Fund, New Laptop',
			'goals.completed' => 'Completed',
			'goals.fullyFunded' => 'Fully funded',
			'goals.inProgress' => 'In progress',
			'goals.totalSaved' => 'Total Saved',
			'goals.stillNeeded' => 'Still needed',
			'goals.totalTarget' => 'Total target',
			'goals.selectTargetDate' => 'Select target date',
			'goals.noTransactionsFoundForThisGoal' => 'No transactions found for this goal.',
			'goals.goalTransactionsSubtitle' => 'Transfers or savings recorded for this goal will appear here.',
			'goals.addGoal' => 'Add Goal',
			'goals.aDedicatedPocketAccountWillBeCreatedAutomaticallyToTrackThisGoal' => 'A dedicated Pocket account will be created automatically to track this goal.',
			'goals.saved' => 'saved',
			'goals.needs' => 'Needs ',
			'goals.more' => ' more',
			'goals.noGoalsYet' => 'No goals yet',
			'goals.setSavingsTargetsADedicatedPocketIsCreatedAutomaticallyForEachGoal' => 'Set savings targets — a dedicated pocket is created automatically for each goal.',
			'goals.percentOfTarget' => ({required Object percent}) => '${percent}% of target',
			'goals.goalsCount' => ({required Object count}) => '${count} goal(s)',
			'goals.fullyFundedCount' => ({required Object count}) => '${count} fully funded',
			'goals.noCompletedGoalsYet' => 'No completed goals yet',
			'goals.completedGoalsWillAppearHere' => 'Goals you complete will appear here.',
			'goals.editGoal' => 'Edit Goal',
			'goals.newGoal' => 'New Goal',
			'goals.nameCannotBeEmpty' => 'Name cannot be empty',
			'goals.targetAmountGreaterThanZero' => 'Target amount must be greater than 0',
			'goals.saveChanges' => 'Save Changes',
			'goals.targetDateLabel' => 'Target Date',
			'goals.activeGoals' => 'Active Goals',
			'goals.completedGoals' => 'Completed Goals',
			'goals.noActiveGoalsYet' => 'No active goals',
			'goals.noActiveGoalsSubtitle' => 'Create a new goal to start saving for your next milestone.',
			'goals.saveInAccount' => 'Save in Account',
			'goals.selectAccount' => 'Select Account',
			'goals.accountRequired' => 'Please select an account',
			'goals.storedIn' => ({required Object account}) => 'Stored in ${account}',
			'icons.aliases.wallet' => 'wallet, money, cash, salary, pay, income, funds',
			'icons.aliases.bank' => 'bank, atm, account, checking, wire, branch',
			'icons.aliases.credit_card' => 'card, credit, debit, visa, mastercard, payment',
			'icons.aliases.money' => 'money, cash, salary, wage, dollar, income, earnings',
			'icons.aliases.piggy_bank' => 'savings, save, piggy bank, deposit, reserve',
			'icons.aliases.coins' => 'coins, change, cents, currency, cash',
			'icons.aliases.currency_circle_dollar' => 'dollar, currency, foreign exchange, forex',
			'icons.aliases.vault' => 'vault, safe, security, reserve, deposit',
			'icons.aliases.chart_line_up' => 'investment, stock, shares, trading, crypto, growth, profit',
			'icons.aliases.chart_line_down' => 'loss, decrease, decline, dip, expense',
			'icons.aliases.chart_pie' => 'budget, allocation, analytics, breakdown, pie chart',
			'icons.aliases.chart_bar' => 'report, stats, performance, analytics, bar chart',
			'icons.aliases.receipt' => 'receipt, bill, slip, voucher, proof',
			'icons.aliases.invoice' => 'invoice, billing, statement, payment request',
			'icons.aliases.calculator' => 'calculator, calculate, math, accounting, sum',
			'icons.aliases.scales' => 'tax, law, balance, justice, legal, compliance',
			'icons.aliases.hand_coins' => 'donation, charity, tip, alms, giving, offering',
			'icons.aliases.trend_up' => 'trend up, increase, profit, gain, rise',
			'icons.aliases.trend_down' => 'trend down, decrease, loss, drop, fall',
			'icons.aliases.cardholder' => 'cardholder, cards, pouch, wallet',
			'icons.aliases.shopping_cart' => 'cart, supermarket, grocery, shopping, mart',
			'icons.aliases.hamburger' => 'burger, fast food, meal, junk food, food',
			'icons.aliases.coffee' => 'coffee, cafe, starbucks, espresso, drink, beverage',
			'icons.aliases.fork_knife' => 'dining, restaurant, food, eat, meal, lunch, dinner',
			'icons.aliases.pizza' => 'pizza, fast food, food, snack, italian',
			'icons.aliases.bowl_food' => 'noodles, soup, ramen, rice, bowl, food, meal',
			'icons.aliases.beer_bottle' => 'beer, alcohol, beverage, drink, pub',
			'icons.aliases.martini' => 'cocktail, martini, bar, nightlife, drinks',
			'icons.aliases.wine' => 'wine, winery, alcohol, dinner, drink',
			'icons.aliases.cooking_pot' => 'cooking, cookware, kitchen, meal, stew',
			'icons.aliases.carrot' => 'vegetables, produce, market, fresh, vegan, healthy',
			'icons.aliases.cake' => 'cake, bakery, birthday, dessert, sweets, pastry',
			'icons.aliases.ice_cream' => 'ice cream, gelato, dessert, sweets, snack',
			'icons.aliases.cookie' => 'cookie, biscuit, snack, treats',
			'icons.aliases.egg' => 'egg, breakfast, grocery, cooking, farm',
			'icons.aliases.fish_simple' => 'fish, seafood, protein, market',
			'icons.aliases.bag' => 'shopping bag, store, retail, purchase, mall',
			'icons.aliases.storefront' => 'shop, store, market, boutique, retail, merchant',
			'icons.aliases.basket' => 'basket, grocery, shopping, market',
			'icons.aliases.barcode' => 'barcode, scan, price, item, product',
			'icons.aliases.tag' => 'discount, promo, sale, tag, deal, offer',
			'icons.aliases.gift' => 'gift, present, surprise, birthday, souvenir',
			'icons.aliases.package' => 'package, parcel, delivery, courier, shipment, order',
			'icons.aliases.t_shirt' => 'clothing, clothes, t-shirt, shirt, fashion, apparel',
			'icons.aliases.sneaker' => 'shoes, sneakers, footwear, boots, fashion',
			'icons.aliases.watch' => 'watch, wristwatch, accessory, time, luxury',
			'icons.aliases.sunglasses' => 'sunglasses, glasses, shades, eyewear, accessory',
			'icons.aliases.tote' => 'tote bag, eco bag, shopping, purse',
			'icons.aliases.handbag' => 'handbag, purse, luxury bag, accessory',
			'icons.aliases.crown' => 'luxury, vip, premium, royalty, reward',
			'icons.aliases.sparkle' => 'beauty, clean, shine, sparkles, special',
			'icons.aliases.car' => 'car, automobile, vehicle, ride, drive',
			'icons.aliases.car_profile' => 'car, sedan, taxi, auto, vehicle',
			'icons.aliases.airplane' => 'airplane, flight, plane, airline, ticket, travel',
			'icons.aliases.airplane_tilt' => 'flight, travel, holiday, aviation',
			'icons.aliases.airplane_takeoff' => 'departure, takeoff, flight, travel, airport',
			'icons.aliases.airplane_landing' => 'arrival, landing, flight, return',
			'icons.aliases.bicycle' => 'bicycle, bike, cycling, ride',
			'icons.aliases.bus' => 'bus, public transport, transit, commute',
			'icons.aliases.train' => 'train, subway, railway, metro, transit',
			'icons.aliases.taxi' => 'taxi, cab, ride-hailing, uber, transport',
			'icons.aliases.gas_pump' => 'gas, fuel, petrol, oil, gasoline',
			'icons.aliases.charging_station' => 'electric vehicle, ev, charging, battery, electric',
			'icons.aliases.map_pin' => 'location, place, destination, gps, map',
			'icons.aliases.globe' => 'travel, worldwide, international, trip, foreign',
			'icons.aliases.tent' => 'camping, tent, outdoor, adventure, nature',
			'icons.aliases.suitcase' => 'luggage, baggage, vacation, trip, travel',
			'icons.aliases.suitcase_rolling' => 'suitcase, travel, suitcase with wheels, flight',
			'icons.aliases.scooter' => 'scooter, moped, ride, motor',
			'icons.aliases.motorcycle' => 'motorcycle, motorbike, bike, ride',
			'icons.aliases.boat' => 'boat, ferry, cruise, ship, sailing',
			'icons.aliases.house' => 'house, home, residence, property, housing',
			'icons.aliases.house_line' => 'neighborhood, residential, suburban, house',
			'icons.aliases.building' => 'building, office, commercial, city',
			'icons.aliases.building_apartment' => 'apartment, flat, condo, rent, lodging',
			'icons.aliases.key' => 'key, access, lock, security, home key',
			'icons.aliases.lightning' => 'electricity, power, utilities, electric bill, energy',
			'icons.aliases.drop' => 'water, utilities, water bill, aqua, liquid',
			'icons.aliases.fire' => 'gas, heating, lpg, energy, stove',
			'icons.aliases.wifi_high' => 'internet, wifi, broadband, network, connection',
			'icons.aliases.plugs' => 'appliances, electronics, power, plug',
			'icons.aliases.television' => 'tv, television, entertainment, screen, streaming',
			'icons.aliases.armchair' => 'furniture, sofa, chair, living room, decor',
			'icons.aliases.bed' => 'bed, mattress, hotel, bedroom, sleep',
			'icons.aliases.wrench' => 'tools, maintenance, repair, plumbing, service',
			'icons.aliases.hammer' => 'construction, renovation, DIY, tools, repair',
			'icons.aliases.paint_roller' => 'painting, renovation, decorating, home improvement',
			'icons.aliases.toilet' => 'toilet, bathroom, plumbing, restroom',
			'icons.aliases.bathtub' => 'bathtub, bath, spa, bathroom',
			'icons.aliases.shower' => 'shower, bathroom, water',
			'icons.aliases.lightbulb' => 'lighting, electricity, bulb, idea, utilities',
			'icons.aliases.first_aid' => 'first aid, emergency, medical, kit, clinic',
			'icons.aliases.pill' => 'medicine, medication, pharmacy, prescription, pills, drugs',
			'icons.aliases.heart_beat' => 'health, heartbeat, pulse, cardio, medical',
			'icons.aliases.syringe' => 'vaccine, injection, blood test, clinical, needle',
			'icons.aliases.stethoscope' => 'doctor, physician, consultation, hospital, checkup',
			'icons.aliases.brain' => 'mental health, psychology, therapy, neurology, brain',
			'icons.aliases.baby' => 'baby, child, toddler, infant, kids',
			'icons.aliases.bandaids' => 'bandage, wound, first aid, care',
			'icons.aliases.thermometer' => 'fever, temperature, sickness, medical',
			'icons.aliases.wheelchair' => 'disability, wheelchair, accessibility, care',
			'icons.aliases.activity' => 'activity, wellness, vitals, tracking, health',
			'icons.aliases.tooth' => 'dentist, dental, teeth, tooth, oral care',
			'icons.aliases.shield_check' => 'insurance, policy, security, guarantee, protection',
			_ => null,
		} ?? switch (path) {
			'icons.aliases.shield_plus' => 'health insurance, medical protection, coverage',
			'icons.aliases.barbell' => 'gym, fitness, workout, weightlifting, exercise',
			'icons.aliases.student' => 'student, school, college, pupil, learner',
			'icons.aliases.graduation_cap' => 'graduation, degree, university, education, college',
			'icons.aliases.book' => 'book, reading, textbook, library',
			'icons.aliases.book_open' => 'study, learning, coursework, reading',
			'icons.aliases.books' => 'books, literature, library, bookstore, research',
			'icons.aliases.exam' => 'exam, test, quiz, grades, evaluation',
			'icons.aliases.pencil' => 'pencil, drawing, writing, sketch, stationary',
			'icons.aliases.pen' => 'pen, writing, signature, document, stationary',
			'icons.aliases.chalkboard' => 'classroom, board, teacher, lecture, school',
			'icons.aliases.certificate' => 'certificate, diploma, course, qualification, training',
			'icons.aliases.backpack' => 'backpack, school bag, bag, student',
			'icons.aliases.ruler' => 'ruler, measuring, stationary, architecture, scale',
			'icons.aliases.game_controller' => 'gaming, games, video games, playstation, xbox, steam',
			'icons.aliases.film_strip' => 'movie, cinema, film, theater, entertainment',
			'icons.aliases.monitor_play' => 'streaming, youtube, netflix, video, watch',
			'icons.aliases.music_notes' => 'music, song, audio, spotify, concert',
			'icons.aliases.headphones' => 'headphones, headset, audio, podcast, listening',
			'icons.aliases.palette' => 'art, painting, drawing, hobby, creativity',
			'icons.aliases.heart' => 'romance, love, partner, family, date',
			'icons.aliases.smiley' => 'fun, recreation, entertainment, happiness',
			'icons.aliases.camera' => 'photography, camera, photos, video, creative',
			'icons.aliases.popcorn' => 'cinema snack, popcorn, movies, theater',
			'icons.aliases.ticket' => 'ticket, admission, event, concert, show',
			'icons.aliases.microphone' => 'karaoke, singing, podcast, voice, mic',
			'icons.aliases.radio' => 'radio, broadcast, audio, news',
			'icons.aliases.speaker_hifi' => 'speaker, sound, audio system, hifi',
			'icons.aliases.mask_happy' => 'theater, drama, performing arts, culture',
			'icons.aliases.volleyball' => 'volleyball, sports, match, recreation',
			'icons.aliases.basketball' => 'basketball, nba, sports, court',
			'icons.aliases.soccer_ball' => 'soccer, football, sports, match',
			'icons.aliases.laptop' => 'laptop, computer, macbook, work, pc',
			'icons.aliases.desktop' => 'desktop, pc, computer, monitor, workstation',
			'icons.aliases.device_mobile' => 'phone, mobile, smartphone, cell, cellular',
			'icons.aliases.devices' => 'gadgets, electronics, hardware, devices',
			'icons.aliases.briefcase' => 'work, business, job, office, career, corporate',
			'icons.aliases.pen_nib' => 'design, graphic, vector, creative, art',
			'icons.aliases.code' => 'coding, software, programming, developer, tech',
			'icons.aliases.folder' => 'files, documents, folder, archive, records',
			'icons.aliases.printer' => 'printer, printing, copy, paper, documents',
			'icons.aliases.mouse' => 'mouse, computer accessories, pointer',
			'icons.aliases.keyboard' => 'keyboard, typing, input, computer',
			'icons.aliases.hard_drives' => 'storage, hard drive, backup, server, data',
			'icons.aliases.cpu' => 'processor, cpu, hardware, chip, computing',
			'icons.aliases.headset' => 'headset, customer service, calls, meeting, zoom',
			'icons.aliases.handshake' => 'deal, partnership, agreement, client, business',
			'icons.aliases.users' => 'family, team, people, group, community',
			'icons.aliases.user' => 'personal, profile, self, individual, account',
			'icons.aliases.paw_print' => 'pets, animals, veterinary, paw',
			'icons.aliases.cat' => 'cat, kitten, pet food, feline',
			'icons.aliases.dog' => 'dog, puppy, canine, pet food',
			'icons.aliases.bird' => 'bird, parrot, avian, pet',
			'icons.aliases.fish' => 'fish, aquarium, seafood, aquatic',
			'icons.aliases.horse' => 'horse, equestrian, riding',
			'icons.aliases.shield_star' => 'family protection, life insurance, guardian',
			'icons.aliases.dots_three' => 'more, options, other, miscellaneous, extra',
			'icons.aliases.star' => 'favorites, star, bookmark, special, rating',
			'icons.aliases.asterisk' => 'note, reference, asterisk, remark',
			'icons.aliases.question' => 'help, support, faq, question, inquiry',
			'icons.aliases.info' => 'information, details, about, notice',
			'icons.aliases.bell' => 'notification, alert, reminder, bell, chime',
			'icons.aliases.calendar' => 'calendar, date, schedule, event, deadline',
			'icons.aliases.clock' => 'time, clock, hour, timer, watch',
			'icons.aliases.flag' => 'goal, milestone, flag, priority, marker',
			'icons.aliases.leaf' => 'eco, nature, organic, plant, environment',
			'icons.aliases.tree' => 'trees, park, nature, landscape, outdoors',
			'icons.aliases.umbrella' => 'umbrella, rain, protection, monsoon, weather',
			'icons.aliases.target' => 'target, aim, goal, objective, target savings',
			'icons.aliases.trophy' => 'achievement, reward, win, success, trophy',
			'lock.confirmPin' => 'Confirm PIN',
			'lock.createPin' => 'Create PIN',
			'lock.pinsDoNotMatch' => 'PINs do not match',
			'lock.reenterPin' => 'Re-enter PIN',
			'lock.enterPinAppLock' => 'Enter PIN for App Lock',
			'lock.incorrectPin' => 'Incorrect PIN',
			'lock.verifyIdentity' => 'Verify Identity',
			'lock.retryInSeconds' => ({required Object seconds}) => 'Try again in ${seconds} seconds',
			'lock.setupPinTitle' => 'Setup PIN',
			'lock.setupPinBody' => 'Please create a PIN first before enabling App Lock or Biometrics.',
			'lock.unlocked' => 'Unlocked',
			'lock.enter6DigitPin' => 'Enter 6-digit PIN',
			'lock.enterPin' => 'Enter PIN',
			'lock.invalidPin' => 'Invalid PIN',
			'lock.tooManyAttempts' => 'Too many attempts',
			'lock.temporarilyLocked' => 'Temporarily locked',
			'lock.authenticateReason' => 'Authenticate to access Poka',
			'onboarding.continueWithCurrency' => 'Continue with selected currency',
			'onboarding.chooseYourBaseCurrency' => 'Choose Your Base Currency',
			'onboarding.thisCurrencyWillBeUsedForAllAccountsPocketsAndTransactionsYouCanChangeThisLaterInSettings' => 'This currency will be used for all accounts, pockets, and transactions. You can change this later in settings.',
			'recurring.addSchedule' => 'Add Schedule',
			'recurring.transactionDetails' => 'Transaction Details',
			'recurring.amount' => 'Amount',
			'recurring.frequency' => 'Frequency',
			'recurring.startDate' => 'Start Date',
			'recurring.recurring' => 'Recurring',
			'recurring.schedules' => 'Schedules',
			'recurring.scheduleDetails' => 'Schedule Details',
			'recurring.deleteSchedule' => 'Delete Schedule',
			'recurring.areYouSureYouWantToDeleteThisRecurringScheduleExistingGeneratedTransactionsWillNotBeDeleted' => 'Are you sure you want to delete this recurring schedule? Existing generated transactions will not be deleted.',
			'recurring.delete' => 'Delete',
			'recurring.triggerHistory' => 'Trigger History',
			'recurring.destinationAccount' => 'Destination Account',
			'recurring.category' => 'Category',
			'recurring.egNetflixSubscription' => 'e.g., Netflix subscription',
			'recurring.selectFirstDueDate' => 'Select first due date',
			'recurring.estMonthlyNet' => 'Est. Monthly Net',
			'recurring.monthlyIn' => 'Monthly In',
			'recurring.monthlyOut' => 'Monthly Out',
			'recurring.noRecurringTransactions' => 'No recurring transactions',
			'recurring.automateBillsLikeSubscriptionsOrSalary' => 'Automate bills like subscriptions or salary. The app will record them on schedule.',
			'recurring.noHistoryFoundForThisSchedule' => 'No history found for this schedule.',
			'recurring.scheduleHistorySubtitle' => 'Transactions generated from this schedule will appear here.',
			'recurring.allocation' => 'Allocation',
			'recurring.active' => 'Active',
			'recurring.paused' => 'Paused',
			'recurring.eachTimeTheAppOpensOverdueRecurringTransactionsAre' => 'Each time the app opens, overdue recurring transactions are automatically recorded in your ledger.',
			'recurring.schedulesCount' => ({required Object count}) => '${count} schedules',
			'recurring.pausedCount' => ({required Object count}) => '${count} paused',
			'recurring.editRecurring' => 'Edit Recurring',
			'recurring.newRecurring' => 'New Recurring',
			'recurring.mustSelectAccount' => 'Must select an account',
			'recurring.sourceAccount' => 'Source Account',
			'recurring.account' => 'Account',
			'recurring.selectAccountPrompt' => 'Select account',
			'recurring.selectDestinationPrompt' => 'Select destination',
			'recurring.selectCategoryOptional' => 'Select category (optional)',
			'recurring.noteLabel' => 'Note',
			'recurring.saveChanges' => 'Save Changes',
			'recurring.createRecurring' => 'Create Recurring',
			'recurring.amountGreaterThanZero' => 'Amount must be greater than 0',
			'recurring.mustSelectStartDate' => 'Must select a start date',
			'recurring.periodDaily' => 'Daily',
			'recurring.periodWeekly' => 'Weekly',
			'recurring.periodMonthly' => 'Monthly',
			'recurring.periodYearly' => 'Yearly',
			'recurring.autoGenerateActive' => 'Will auto-generate transactions',
			'recurring.autoGeneratePaused' => 'Paused — no transactions will be generated',
			'recurring.recurringIncome' => 'Recurring Income',
			'recurring.recurringExpense' => 'Recurring Expense',
			'recurring.recurringTransfer' => 'Recurring Transfer',
			'recurring.nextDateLabel' => ({required Object date}) => 'Next: ${date}',
			'recurring.next7Days' => 'Next 7 days',
			'recurring.record' => 'Record',
			'recurring.skip' => 'Skip',
			'recurring.occurrenceRecorded' => 'Recorded',
			'recurring.occurrenceSkipped' => ({required Object date}) => 'Skipped until ${date}',
			'recurring.dueTomorrow' => 'Due tomorrow',
			'reports.title' => 'Reports',
			'reports.overview' => 'Financial Overview',
			'reports.tabCashflow' => 'Cashflow',
			'reports.tabBudgets' => 'Budgets & Goals',
			'reports.period' => 'Period',
			'reports.thisMonth' => 'This Month',
			'reports.lastMonth' => 'Last Month',
			'reports.last3Months' => '3 Months',
			'reports.last6Months' => '6 Months',
			'reports.custom' => 'Custom',
			'reports.income' => 'Income',
			'reports.expense' => 'Expense',
			'reports.netSavings' => 'Net Savings',
			'reports.netCashflow' => 'Net Cash Flow',
			'reports.cashflow' => 'Cash Flow',
			'reports.savingsRate' => 'Savings Rate',
			'reports.topCategories' => 'Top Categories',
			'reports.topExpenses' => 'Top Expenses',
			'reports.topIncome' => 'Top Income',
			'reports.monthlyTrend' => 'Monthly Trend',
			'reports.cashflowTrend' => 'Income vs Expense Trend',
			'reports.budgetBreakdown' => 'Budget Breakdown',
			'reports.budgetUtilization' => 'Budget Utilization',
			'reports.spendingAllocation' => 'Spending Allocation',
			'reports.noData' => 'No data for this period',
			'reports.noExpenseDataDesc' => 'Record expense transactions to see your spending allocation.',
			'reports.noBudgets' => 'No budgets configured',
			'reports.noBudgetsDesc' => 'Add budgets to track your spending limits',
			'reports.onTrack' => 'On track',
			'reports.needsAttention' => 'Needs attention',
			'reports.overBudget' => 'Over budget',
			'reports.onBudget' => 'Within limit',
			'reports.needs' => 'Needs',
			'reports.wants' => 'Wants',
			'reports.savings' => 'Savings',
			'reports.other' => 'Other',
			'reports.total' => 'Total',
			'reports.average' => 'Average',
			'reports.remaining' => 'Remaining',
			'reports.spent' => 'Spent',
			'reports.limit' => 'Limit',
			'reports.txCount' => ({required Object count}) => '${count} transactions',
			'reports.selectDateRange' => 'Select Date Range',
			'reports.apply' => 'Apply',
			'reports.from' => 'From',
			'reports.to' => 'To',
			'reports.comparedTo' => ({required Object period}) => 'vs ${period}',
			'reports.higher' => 'higher',
			'reports.lower' => 'lower',
			'reports.same' => 'same as',
			'reports.noChange' => 'No change',
			'reports.percent50' => '50%',
			'reports.percent30' => '30%',
			'reports.percent20' => '20%',
			'reports.rule503020' => '50/30/20',
			'reports.prevLastMonth' => 'last month',
			'reports.prevMonth' => 'prev month',
			'reports.prev3Months' => 'prev 3 mo',
			'reports.prev6Months' => 'prev 6 mo',
			'reports.prevPeriod' => 'prev period',
			'reports.exportExcel' => 'Export to Excel',
			'reports.exportExcelSuccess' => 'Excel exported successfully',
			'reports.exportExcelError' => 'Failed to export Excel file',
			'settings.title' => 'Settings',
			'settings.preferences' => 'Preferences',
			'settings.baseCurrency' => 'Base Currency',
			'settings.theme' => 'Theme',
			'settings.language' => 'Language',
			'settings.numberFormat' => 'Number Format',
			'settings.selectNumberFormat' => 'Select Number Format',
			'settings.formatSystem' => 'App Default',
			'settings.formatId' => '1.000.000,00',
			'settings.formatUs' => '1,000,000.00',
			'settings.formatFr' => '1 000 000,00',
			'settings.system' => 'System',
			'settings.english' => 'English',
			'settings.indonesia' => 'Indonesia',
			'settings.malay' => 'Bahasa Melayu',
			'settings.vietnam' => 'Tiếng Việt',
			'settings.russian' => 'Russian',
			'settings.spanish' => 'Spanish',
			'settings.portuguese' => 'Portuguese',
			'settings.german' => 'German',
			'settings.security' => 'Security',
			'settings.appLock' => 'App Lock',
			'settings.appLockDesc' => 'Protect app with PIN',
			'settings.biometrics' => 'Biometrics',
			'settings.biometricsDesc' => 'Use fingerprint to unlock',
			'settings.dataManagement' => 'Data Management',
			'settings.backupRestore' => 'Backup & Restore',
			'settings.backupRestoreDesc' => 'Save or restore your data',
			'settings.clearOld' => 'Clear Old Transactions',
			'settings.clearOldDesc' => 'Remove transactions older than 1 year',
			'settings.resetData' => 'Reset Data',
			'settings.resetDataDesc' => 'Erase all app data locally',
			'settings.support' => 'Support',
			'settings.faq' => 'FAQ',
			'settings.faqDesc' => 'Frequently Asked Questions',
			'settings.about' => 'About Poka CE',
			'settings.aboutDesc' => 'Version and legal information',
			'settings.selectTheme' => 'Select Theme',
			'settings.themeLight' => 'Light',
			'settings.themeDark' => 'Dark',
			'settings.selectLanguage' => 'Select Language',
			'settings.oldTransactionsCleared' => 'Old transactions cleared successfully',
			'settings.appDataReset' => 'App data reset successfully',
			'settings.failedToExportLogs' => 'Failed to export logs',
			'settings.easterEggRemaining' => ({required Object remaining}) => '${remaining} taps away from a surprise...',
			'settings.easterEggFound' => '🎉 You found the easter egg!',
			'settings.selectCurrency' => 'Select Currency',
			'settings.openSourceLicenses' => 'Open Source Licenses',
			'settings.checkForUpdates' => 'Check for Updates',
			'settings.viewLatestReleasesOnGithub' => 'View latest releases on GitHub',
			'settings.helpIssues' => 'Help & Issues',
			'settings.reportBugsOrRequestFeatures' => 'Report bugs or request features',
			'settings.legal' => 'Legal',
			'settings.termsOfService' => 'Terms of Service',
			'settings.readOurTermsAndConditions' => 'Read our terms and conditions',
			'settings.privacyPolicy' => 'Privacy Policy',
			'settings.learnHowWeHandleYourData' => 'Learn how we handle your data',
			'settings.viewThirdpartySoftwareLicenses' => 'View third-party software licenses',
			'settings.advanced' => 'Advanced',
			'settings.exportDebugLogs' => 'Export Debug Logs',
			'settings.shareErrorLogsForTroubleshooting' => 'Share error logs for troubleshooting',
			'settings.search' => 'Search...',
			'settings.errorLoadingContent' => 'Error loading content',
			'settings.noLicensesFound' => 'No licenses found',
			'settings.pokaCe' => 'Poka CE',
			'settings.communityEdition' => 'Community Edition',
			'settings.aboutDescription' => 'A free and open-source personal finance manager designed to help you track expenses, manage budgets, and monitor your accounts locally.',
			'settings.copyright' => '© 2026 POKA. All rights reserved.',
			'settings.noResultsFound' => 'No Results Found',
			'settings.weCouldntFindAnyCurrencyMatching' => ({required Object search}) => 'We couldn\'t find any currency matching "${search}".',
			'settings.notSet' => 'Not Set',
			'settings.exportExcel' => 'Export to Excel',
			'settings.exportExcelDesc' => 'Export transactions, accounts, and categories to .xlsx',
			'settings.exportExcelSuccess' => 'Excel exported successfully',
			'settings.exportExcelError' => 'Failed to export Excel file',
			'settings.currencyLockedToast' => 'Currency cannot be changed after transactions are recorded. Please reset data if you wish to change it.',
			'shared.authRequired' => 'Authentication Required',
			'shared.hexColorCode' => 'Hex Color Code',
			'shared.apply' => 'Apply',
			'shared.enterAmount' => 'Enter Amount',
			'shared.selectCategory' => 'Select Category',
			'shared.egFf5733' => 'e.g., FF5733',
			'shared.amount' => 'Amount',
			'shared.noCategoriesAvailable' => 'No categories available.',
			'shared.noWalletsFoundPleaseCreateOneFirst' => 'No wallets found. Please create one first.',
			'shared.balance' => 'Balance: ',
			'shared.optional' => 'Optional',
			'shared.customColor' => 'Custom Color',
			'shared.selectWallet' => 'Select Wallet',
			'transactions.searchTransactions' => 'Search transactions...',
			'transactions.failedToLoad' => 'Failed to load transactions',
			'transactions.cancel' => 'Cancel',
			'transactions.delete' => 'Delete',
			'transactions.goToToday' => 'Go to Today',
			'transactions.addItem' => 'Add Item',
			'transactions.saveSplitTransaction' => 'Save Itemized Receipt',
			'transactions.transactionType' => 'Transaction Type',
			'transactions.applyFilter' => 'Apply Filter',
			'transactions.noAccountsAvailable' => 'No accounts available',
			'transactions.account' => 'Account',
			'transactions.category' => 'Category',
			'transactions.done' => 'Done',
			'transactions.save' => 'Save',
			'transactions.transactions' => 'Transactions',
			'transactions.splitTransaction' => 'Itemized Receipt',
			'transactions.from' => 'From',
			'transactions.to' => 'To',
			'transactions.empty' => '+/-',
			'transactions.filtered' => 'Filtered',
			'transactions.netBalance' => 'Net Balance',
			'transactions.income' => 'Income',
			'transactions.expense' => 'Expense',
			'transactions.selectCategory' => 'Select Category',
			'transactions.filter' => 'Filter',
			'transactions.backToToday' => 'Back to today',
			'transactions.deleteTransaction' => 'Delete Transaction',
			'transactions.deleteTransactionWarning' => 'Deleting this transaction will revert your account balance and budget to their previous state.',
			'transactions.out' => 'Out ',
			'transactions.noTransactions' => 'No transactions',
			'transactions.addNote' => 'Add note',
			'transactions.noItemsYet' => 'No items yet',
			'transactions.tapAddItemToBeginSplittingntheTransaction' => 'Tap "Add Item" to itemize this receipt across categories.',
			'transactions.addAtLeastOneMoreItemToSave' => 'Add at least one more item to save.',
			'transactions.noTransactions1' => 'No Transactions',
			'transactions.reset' => 'Reset',
			'transactions.incoming' => 'In ',
			'transactions.nothingRecordedFor' => ({required Object period}) => 'Nothing recorded for ${period}.',
			'transactions.splitItems' => ({required Object count}) => '${count} receipt items',
			'transactions.itemsCount' => ({required Object count}) => '${count} item(s)',
			'transactions.transactionsCount' => ({required Object count}) => '${count} transactions',
			'transactions.editTransaction' => 'Edit Transaction',
			'transactions.newTransaction' => 'New Transaction',
			'transactions.fromAccount' => 'From Account',
			'transactions.toAccount' => 'To Account',
			'transactions.need' => 'Need',
			'transactions.want' => 'Want',
			'transactions.saving' => 'Saving',
			'transactions.addNoteEllipsis' => 'Add note...',
			'transactions.editItem' => 'Edit Item',
			'transactions.newItem' => 'New Item',
			'transactions.viewModeDay' => 'Day',
			'transactions.viewModeWeek' => 'Week',
			'transactions.viewModeMonth' => 'Month',
			'transactions.viewModeDaily' => 'Daily',
			'transactions.viewModeWeekly' => 'Weekly',
			'transactions.viewModeMonthly' => 'Monthly',
			'transactions.debt' => 'Debt',
			'transactions.recurring' => 'Recurring',
			'transactions.transfer' => 'Transfer',
			'transactions.weekNumber' => ({required Object weekNum, required Object date}) => 'Week ${weekNum} · ${date}',
			'transactions.insufficientBalance' => 'Insufficient Balance',
			'transactions.insufficientBalanceWarning' => ({required Object amount, required Object account, required Object balance}) => 'The amount (${amount}) exceeds the current balance in ${account} (${balance}). Perhaps you forgot to record income first?',
			'transactions.insufficientBalanceConsequence' => 'Your account balance will become negative if you proceed.',
			'transactions.continueAnyway' => 'Continue Anyway',
			'transactions.checkAgain' => 'Check Again',
			'transactions.transactionDeleted' => 'Transaction deleted',
			'transactions.transactionRestored' => 'Transaction restored',
			'transactions.allocation' => 'Allocation',
			'transactions.recordAgain' => 'Record again',
			_ => null,
		};
	}
}
