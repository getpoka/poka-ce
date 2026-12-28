# Changelog

All notable changes to Poka CE will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v1.3.0] - 2026-12-29

### Added
- Upcoming payments: Recurring now lists what is due in the next 7 days. Tap one to record it, change the amount first, or skip it. Anything you leave alone is still recorded on its due date.
- A reminder at 9 AM the day before a scheduled payment is due.
- Record a transaction again: swipe it left on Transactions and tap copy to open the form with the same details, dated now.

### Changed
- New Poka CE logo on the app icon, splash screen, About page and README. The app icon now adapts to the launcher's shape and supports themed icons on Android 13 and later.
- Notifications now use a one-color Poka CE icon.
- Deleting an account or pocket now warns that its transactions are permanently deleted too.

### Fixed
- Fixed the Cash Flow, Categories and Budget cards on Home and the amounts in Reports showing 100 times too much for currencies with decimals, such as USD.
- Budgets, debts, recurring, accounts and categories no longer show English labels such as "left", "ACTIVE" and "ASSETS" in other languages.
- Fixed the app lock not returning after the app spent more than a minute in the background.
- Fixed changing the total of a debt leaving its remaining amount and status out of date.
- Recurring transactions now catch up on every missed period instead of only one, return to the 29th, 30th or 31st after a shorter month, and no longer stall when clocks go back. Missed periods are added the next time you open the app.
- Fixed reminders for debts that are already paid, and amounts in debt reminders showing without decimals.
- Fixed deleting an account making the balances of other accounts disagree with their transactions. Scheduled transfers into a deleted account are paused.
- Restoring a backup no longer risks the current data when the new file cannot be written completely.
- Excel exports now show amounts with the correct decimals for currencies such as USD and KWD.
- Fixed completing a goal filling in an amount 100 times too large for currencies with decimals.
- Budgets that reset on the 29th, 30th or 31st no longer skip or overlap days in shorter months, and invalid reset days are rejected.
- Reports now compare a month with the whole previous month, and custom ranges include their full first and last day.

## [v1.2.0] - 2026-12-12

### Added
- Spending calendar (open it from the calendar icon on Transactions): each day is tinted by how much you spent, tap a day to see its transactions, and upcoming recurring payments and debt due dates are marked on their dates. Supports the same filters as the transaction list.
- Spending heatmap for the last 12 months in Reports > Cashflow; tap any day to open it in the calendar.

## [v1.1.21] - 2026-12-05

### Fixed
- Fixed Android release builds failing during lint on JDK 17 by updating the Android Gradle Plugin to 9.3.2.

## [v1.1.20] - 2026-12-03

### Added
- Tapping a top category in Reports now opens the matching transactions for the selected period.

### Fixed
- Fixed editing the date of a debt's initial loan transaction marking the whole debt as paid, by no longer counting the disbursement transaction as a repayment.

## [v1.1.18] - 2026-10-31

### Fixed
- Fixed currency search empty state displaying literal variable syntax instead of the searched keyword.
- Corrected Indonesian translation inconsistencies across onboarding currency notes, debt actions, and localized phrasing.
- Fixed split transaction item lists, forms, and summary tiles ignoring custom currency formatting parameters.
- Fixed itemized receipt item editing and deletion unintentionally duplicating items by preserving existing item identifiers.

## [v1.1.17] - 2026-10-29

### Added
- Expanded base currency list to 161 sovereign fiat ISO 4217 currencies worldwide.
- Added full multilingual support for Russian, Spanish, Portuguese, and German across settings, navigation, and core modules.

## [v1.1.16] - 2026-10-26

### Added

- Added support for interest and extra fees on debts and loans with dedicated fields for received or lent principal amount and total repayment obligation.

## [v1.1.15] - 2026-10-15

### Added

- Expanded icon catalog to over 170 icons across comprehensive spending and lifestyle categories.
- Instant search filter with empty-state feedback in the icon picker sheet.
- Multilingual search support allowing icons to be found using keywords in English, Indonesian, Malay, and Vietnamese.

### Changed

- Replaced horizontal tab pills in the icon picker with categorized vertical sections for easier scrolling and browsing.
- Bumped ForUI to 0.27.6.

### Fixed

- Fixed compact currency formatting in Indonesian and Malay to use "Jt" for millions instead of "M".

## [v1.1.14] - 2026-10-10

### Changed

- Removed rectangular clipping frame from the application logo on the About screen.
- Renamed "split transaction" terminology to "Itemized Receipt" ("Rincian Struk") for clarity on single-receipt multi-item entries.
- Redesigned itemized receipt list to use standalone transaction cards matching the main transaction list style.

### Fixed

- Fixed Android release build failure by updating Android Gradle Plugin to 9.1.0, Gradle Wrapper to 9.3.1, Kotlin to 2.4.0, and library compileSdk to 37.

## [v1.1.13] - 2026-10-09

### Fixed

- Fixed potential crash when closing forms or sheets while background operations are still pending.
- Guarded notifiers against `UnmountedRefException` by adding `ref.mounted` checks and using `ref.invalidate` across asynchronous gaps.

## [v1.1.12] - 2026-10-02

### Added

- Added horizontal scroll indicator dots to dashboard quick actions when items exceed viewport width.
- Pull-to-refresh support on all list and detail screens.
- Added extensible account balance builder provider for external consumers to format account balances in the pocket selector.
- Added extensible sync refresh hook enabling external consumers to inject a cloud sync callback on pull-to-refresh.
- Added shared `PokaRefreshable` widget wrapping pull-to-refresh with optional external sync support.

### Changed

- Standardized chevron icon sizes to 16px across category, pocket, and scope selector tiles.
- Optimized vertical spacing between dashboard quick actions and analytics carousel.
- Refined spending activity card metrics on the dashboard to calculate totals and daily averages strictly from the active 7-day window.
- Simplified transaction category labels to show specific subcategory names directly, preventing truncation in recent transaction rows.
- Allowed wallet card titles to wrap to two lines to prevent abrupt text cutoffs.
- Defaulted transaction list grouping to the monthly view to immediately display the active month's transactions and summaries.

## [v1.1.11] - 2026-09-27

### Added

- Established a strict three-tier date and time architecture: calendar dates, wall-clock transaction timestamps, and system audit instants are now stored and handled independently to prevent timezone drift.

### Changed

- Standardized section spacing and layout rhythms across detail pages and forms for a more consistent visual hierarchy.
- Improved dark mode tab and pill contrast across dashboard analytics, report period filters, and icon pickers.


### Removed

- Removed unused dependencies and obsolete input widgets to reduce package size and improve build times.

### Fixed

- Prevent bottom navigation bar clipping on Android devices with 3-button navigation by enabling safe area bottom padding.

## [v1.1.10] - 2026-09-26

### Fixed

- Fixed bottom navigation bar being cut off on Android devices with 3-button navigation (ref: duobaseio/forui#1204, duobaseio/forui#1205).

## [v1.1.9] - 2026-09-25

WCAG AA accessibility color compliance, dark mode contrast refinements, and extensible quick actions architecture.

### Added

- WCAG AA accessibility compliant color tokens across light and dark theme palettes to guarantee text and UI element contrast readability.
- Dynamic icon alpha boost in dark mode to preserve vibrant category and account branding across dark surfaces.
- Extensible `QuickActionsService` hooks (`buildShortcutItems` and `onActionTriggered`) enabling modular subclassing and custom app shortcuts.

### Changed

- Refined dark mode primary brand color, surface pill tabs, and filter controls for enhanced contrast and visual hierarchy.
- Centralized theme color tokens and eliminated legacy, unused color palettes across the application.
- Refined account pocket badge counts to accurately display all active sub-pockets and improved pocket section visibility.

## [v1.1.8] - 2026-09-24

### Added

- Added extensible locked-currency tap handler allowing downstream packages to inject custom actions or upgrade prompts.

## [v1.1.7] - 2026-09-24

### Added

- Added full app translations for Bahasa Melayu (`ms`) and Tiếng Việt (`vi`).
- Added extensible form sheet builder providers for budget, debt, and recurring forms to support modular UI customization via Riverpod overrides.

### Changed

- Prevented base currency modification when transactions are recorded in single-currency mode, with disabled visual styling and toast notice.

## [v1.1.6] - 2026-09-24

### Changed

- Consolidated app branding configuration and explicitly defined image assets.

### Fixed

- Fixed financial forms across goals, budgets, debts, accounts, and recurring transactions to correctly pre-fill and convert monetary amounts based on currency precision.
- Updated form sheets and validation logic to use `toMajorExpression` for initial input values and `toMinorUnits` for minor currency unit persistence.

## [v1.1.5] - 2026-09-24

### Fixed

- Fixed split transaction sub-items incorrectly displaying amounts in the display currency instead of the account's native currency.
- Enhanced bottom sheet interaction to allow closing quick selection menus and filters by tapping outside, while safeguarding data entry forms from accidental closure and input loss.


## [v1.1.4] - 2026-09-23

Responsive layout constraints, UI component style refinements, and antislop updates.

### Added

- Constrained app maximum layout width on tablets and wide screens to maintain unified UI proportions.
- Dynamic text scaling clamps preventing layout distortions at extreme accessibility font scaling levels.

### Changed

- Refined flat segmented controls, tab tracks, and pill chips across dashboard and report screens matching ForUI design tokens.
- Updated donut chart center spacing to transparent for cohesive theme contrast.
- Polished transaction filter sheet layout and bottom sheet padding.

### Fixed

- Fixed widget test viewport overflow in debt repayment sheet tests.

## [v1.1.3] - 2026-09-23

### Fixed

- Fixed an issue where opening the transaction form defaulted to the root wallet instead of its Main Pocket, causing balance mismatches after reconciliation.


## [v1.1.2] - 2026-09-21

Scrolling support and bounded height constraints for multi-item split transaction sheets and fit-content sheet optimizations.

### Fixed

- Fixed layout overflow in transaction split sheet with high item counts by enabling nested scrolling.
- Bounded transaction split sheet maximum height to 85% of screen height to preserve the backdrop scrim.
- Updated fit-content sheet handler in `showPokaSheet` to respect `maxRatio` constraints.

## [v1.1.1] - 2026-09-20

Component modularization and 1-class-1-file architecture refactor across goals, transactions, and reports modules.

### Changed

- Modularized goal form sheet by extracting parent account selector and automatic pocket notice into standalone components.


## [v1.1.0] - 2026-09-20

Purpose-driven account hierarchy, balance reconciliation, and streamlined pocket management.

### Added

- Purpose-driven account architecture anchoring all pockets and savings goals directly under physical root accounts (Bank BCA, Mandiri, Cash, etc.).
- Savings goal pocket nesting: goals now store funds inside a dedicated pocket of the user's chosen root bank account, with parent bank badges displayed on goal cards.
- Dedicated savings goals section in Account Detail page with real-time progress bars and dynamic visibility (automatically hidden when an account has no goals).
- Balance reconciliation use case and bottom sheet (`AccountReconcileSheet`) allowing instant balance adjustments via automatic reconciliation transactions when real m-banking balances differ.
- Automatic main pocket initialization on new accounts to guarantee a default balance destination.

### Changed

- Eradicated phantom "Goals" container account; total account balance now aggregates Main Pocket, Spending Pockets, and Goal Pockets, matching 100% with real-world bank statements.
- Streamlined pocket creation flow: pockets are now initialized with zero initial balance and inherit parent classification without redundant initial balance inputs or tabs; pocket funding is performed explicitly via transfers.
- Removed redundant Goals & Savings accordion section from the top-level accounts list page to maintain a focused accounts overview.
- Restricted goal pockets to transfer-only operations, excluding them from regular expense and income account selectors to safeguard targeted savings balances.

### Fixed

- Fixed synchronization between goal records and underlying pocket accounts so updates to goal name, icon, and color propagate atomically.
- Fixed deletion validation for completed goals to evaluate actual remaining pocket balance instead of target savings amount.

## [v1.0.2] - 2026-09-17

UI builder slot extensibility, datetime localization, and dependency upgrades.

### Added

- Customizable transaction timestamp and amount slot builders in transaction tiles for injecting extensible metadata or currency indicators.
- Extensible goal form sheet builder provider to customize goal creation and edition flows.

### Changed



### Fixed

- Fixed transaction timestamps and dates formatting in UTC instead of the user's local device time.

## [v1.0.1] - 2026-09-12

Post-GA stabilization, security hardening, and database query optimization release.

### Security

- Disabled Android ADB backup (`android:allowBackup="false"`) in `AndroidManifest.xml` to prevent plaintext data extraction via USB debugging.
- Strengthened backup encryption key derivation to 100,000 PBKDF2 iterations and enforced standard UTF-8 password encoding.
- Hardened encrypted backup validation with a 50MB file size ceiling and verified SQLite 3 magic header before database restoration.
- Sanitized Riverpod talker observer logging by masking provider state values and restricting verbose lifecycle logging to debug mode.
- Implemented background app lifecycle auto-lock with a 1-minute grace period respecting active system sheets and photo pickers.

### Performance

- Added database indexes for `transaction_date`, `account_id`, `transaction_items.transaction_id`, `transaction_items.category_id`, and `accounts.parent_id`.
- Configured SQLite runtime PRAGMAs (`synchronous = NORMAL`, `temp_store = MEMORY`, `cache_size = -64000`) for improved throughput and reduced flash storage wear.
- Offloaded Excel file compression and encoding to a background Dart isolate (`Isolate.run`), eliminating UI thread hitches during transaction exports.
- Executed atomic WAL checkpoint (`PRAGMA wal_checkpoint(TRUNCATE)`) prior to backup packaging to ensure complete transaction persistence.

### Changed

- Bundled regular offline fonts locally and removed runtime `google_fonts` network fetching dependency.
- Removed redundant font fallbacks and unused Cupertino widget dependencies.


### Fixed

- Fixed unreleased `TextEditingController` and `FocusNode` memory leaks across transaction, split item, and debt repayment note modal dialogs.
- Ensured unresolved arithmetic keypad expressions evaluate automatically upon saving transactions.

## [v1.0.0] - 2026-09-11

Initial General Availability release of Poka CE.

### Changed

- Enforced offline-only typography runtime mode (`allowRuntimeFetching = false`), guaranteeing Inter and Plus Jakarta Sans render from local assets with zero external network access.
- Standardized Android application launcher label to TitleCase `Poka CE`.
- Expanded default category catalog to 62 expense and income categories with rich sub-categories and diverse iconography.
- Excluded sub-pockets and virtual goal accounts from the active accounts counter badge on Net Worth cards while preserving full balance aggregation across all active accounts and pockets.
- Hardened Android ProGuard/R8 rules for local notifications, biometric authentication, secure storage, and Drift SQLite engine.
- Configured Dart code obfuscation, debug symbol splitting, and packaging metadata stripping for release builds.
- Standardized release APK distribution naming convention to `poka-v<version>-<abi>.apk` and automated SHA-256 checksums generation in release workflow.
- Enhanced About settings page with a direct 'Check for Updates' release link referencing centralized repository configuration.
- Enhanced empty views across Debt, Goal, Budget, Recurring, Account, Dashboard, and Report sections with informative subtitles and contextual descriptions.
- Streamlined Goals page into a unified single-stream layout, replacing header filter chips with a dedicated section for completed goals.
- Aligned Debt repayment sheet layout with the transaction form sheet, replacing the floating outline button with an integrated meta bar featuring note editing and an interactive quick pay-in-full toggle action.

### Fixed

- Resolved `RecurringListNotifier` lifecycle disposal error during active screen navigation and background runner processing.
- Fixed content clipping in `PokaEmptyViewCentered` on tall viewports by enforcing safe min-height constraints.
- Standardized container borders on empty view components to appear only when succeeded by additional page sections.

## [v1.0.0-rc.2] - 2026-09-10

Release Candidate 2 for Poka CE v1.0.0. Incorporates all smoke testing bug fixes and stabilization improvements discovered during RC.1 evaluation.

### Fixed

- Fixed missing allocation badge (Need, Want, Saving) on split item preview list in transaction creation sheet.
- Resolved category resolution for split transaction child items when expanded, preventing them from falling back to "Uncategorized".
- Restored standard close button on Debt edit sheet and eliminated unconfirmed direct delete action.
- Added swipe-to-edit and swipe-to-delete interactions to repayment history items in Debt detail page.
- Add semantic debt and loan labels and handshake icon for unassigned debt repayment transactions in `RecentTransactionTile`.
- Correct confirmation dialog description for backup restore to accurately describe data replacement instead of data deletion.
- Ensure clean database teardown and WAL/SHM file cleanup before disk write on backup restore, and reload all feature state providers reactively without requiring app restart.
- Ensure base currency selected during onboarding immediately takes effect across the session by marking `SettingsNotifier` with `keepAlive: true` and removing fragile disposal guards.
- Fixed unlocalized date headers and month navigation labels on the Transactions page by wiring intl locale initialization and date formatters to active locale.
- Fixed hardcoded transaction type tab labels in `TransactionTypeSwitcher` to use localized strings.
- Fixed balance visibility privacy toggle being bypassed across Dashboard cards (Cash Flow, Spending Activity, Categories, and Budgets).
- Added header privacy eye action button on the Reports page and obscured financial amounts across category rankings, spending allocation rules, and cashflow charts when privacy mode is enabled.
- Resolved toast notification freeze on mobile touch interactions and route transitions by introducing `showPokaToast` with an independent watchdog timer and post-frame dismissal.
- Standardized actionable undo toast positioning to `bottomCenter` (`showPokaActionToast`) for optimal one-handed thumb ergonomics.
- Added notification runtime permission verification and rationale sheet for Android 13+ and iOS when configuring backup reminders, preventing silent reminder delivery drops.
- Added `POST_NOTIFICATIONS` permission declaration in AndroidManifest.
- Added direct test notification trigger in the backup reminder sheet to verify local notification delivery and vibration immediately.

## [v1.0.0-rc.1] - 2026-09-09

Release Candidate 1 for Poka CE v1.0.0. All planned features for v1 are code-frozen. This build enters the smoke testing phase prior to the official v1.0.0 release.

### Added

- 5-second Undo Delete for transactions with a temporary toast allowing users to restore deleted transactions, line items, and account balance mutations.
- Periodic backup reminder with customizable intervals (Off, Weekly, Monthly), tracking last backup timestamps and alerting users when backups are due.
- Multi-sheet Excel export (`.xlsx`) exporting transactions, accounts, and categories via native system sharing.

- Insufficient balance confirmation warning dialog when creating or editing outgoing transactions (expense and transfer) that exceed available account balance, allowing users to proceed or review.
- Reusable `PokaDonutChart` component unifying donut chart styling across Home and Reports with modern slim geometry and crisp section dividers.

### Changed

- Modernized dashboard spending bar chart with subtle background tracks, bottom-aligned fill, and unified 6px border radius.
- Elevated reports cashflow bar chart with widened rods (13px), consistent top corner radius (6px), and softer gridlines.
- Harmonized category breakdown chart and summary hero card in reports with unified donut styling.

## [v0.1.0-beta.5] - 2026-09-08

Comprehensive bilingual localization (English & Indonesian), visual Net Worth sparkline trends, entity creation prefill support, and critical database integrity fixes for transaction reversals and recurring schedules.

### Added

- Comprehensive bilingual localization support for English and Indonesian across all screens, navigation bars, bottom sheets, form dialogs, and local notifications.
- Visual net worth trend sparkline on the dashboard hero balance card.
- Support for pre-filling initial values (accounts, transaction types, dates) when opening creation form sheets.
- Automated pluralization formatting for account pocket counters (`1 pocket` / `N pockets`).

### Changed

- Replaced all hardcoded UI text with dynamic Slang localization bindings across all feature modules.
- Localized financial report date ranges, navigation headers, and relative period comparisons (`last month`, `previous month`).

### Fixed

- Resolved database integrity issues by ensuring balance mutations and budget deductions are reliably reversed when transactions are deleted.
- Fixed debt creation and repayment flows to accurately synchronize and deduct linked budget spending records.
- Prevented date drift in recurring transactions so scheduled bills advance accurately.
- Preserved adaptive vector icons for Android App Shortcuts on release builds (ProGuard/R8).
- Fixed sparkline endpoint dot clipping on compact screens.


## [v0.1.0-beta.4] - 2026-09-05

### Added

- Android App Shortcuts for home screen quick navigation (`Add Transaction`, `Add Account`, `Add Category`, `Add Goal`) with dedicated adaptive vector icons.
- Interactive collapsible daily transaction groups with smooth expanding/collapsing animations, rotating carets, and transaction count badges.
- Standardized dual-font typography system: **Plus Jakarta Sans** for UI text and **Tabular Inter** for all financial numbers and amounts.
- Global currency master catalog decoupled from essential database seeding for faster app initialization.

### Changed

- Refined balance and hero card typography to 22px (`amountSection`) across Home Net Worth, Account Hero, and Transaction Summary cards.
- Polished transaction list item styling: standardized 14px semibold category label, removed split tree lines in favor of clean 16px YAML-style indentation.
- Replaced 8×8 circular date bullets with 4×16px vertical accent bars matching `PokaSectionLabel`.
- Streamlined Transaction Filter sheet by removing redundant labels and normalizing active chip borders.

### Fixed

- Preserved date group collapse states across `SliverList.builder` viewport recycling and data mutations.
- Resolved codebase architectural violations (eliminated `dynamic`, removed `throw` inside repositories/notifiers, centralized inline styling).
- Updated mock interfaces and assertions across reports, filters, and settings test suites.

### Testing & Quality

- Raised test suite code coverage past 85% across models, repositories, and UI widgets.

### Docs & Chores

- Established CE-specific architectural boundary rules, coding standards, and contribution guidelines.
- Configured automated PR-Agent workflow with custom review guidelines and enhanced PR template.
- Suppressed Gradle deprecation warnings and added branding asset generation scripts.

## [v0.1.0-beta.3] - 2026-09-02

### Added

- `dashboardHeaderBuilderProvider` to allow dynamic injection of custom dashboard headers via Riverpod, preserving CE blindness.
- Integrated Codium PR Agent workflow using DeepSeek via LiteLLM for automated code reviews.

### Changed

- Refactored `DashboardQuickActions` to display a maximum of 5 items horizontally centered, with text overflow handled via `ellipsis`.
- Migrated all form sheets across the app to use proper Form-based validation logic.
- Refined Markdown typography and beautified the FAQ page layout.
- Flattened presentation widget structures for smaller, more focused features.
- Switched to UUIDv7 for deterministic, time-sorted transaction IDs.

### Fixed

- Resolved asset loading path bugs and state lifecycle issues.
- Ensured form inputs are properly validated inside notifiers before triggering save actions.
- Reset FAB (Floating Action Button) visibility states correctly when switching tabs in the main shell.
- Fixed e2e test failures introduced by the new form validation migration.

### CI & Chores

- Formatted and organized `pubspec.yaml` dependencies.
- Optimized GitHub Actions workflows to save runner minutes by only triggering when a PR is marked as "Ready for Review".

## [v0.1.0-beta.2] - 2026-09-01

### Added

- Bundled Google Fonts offline to preserve visual consistency without network dependencies.
- Transaction list search — find transactions by note or amount directly from the list.
- Category management with strict hierarchy and improved UX (parent/child constraints, better empty states).
- Goal accounts shown in a dedicated section on the accounts screen.
- About page now shows the release version based on the current GitHub tag.

### Changed

- Standardized empty states across the application.
- Removed extra top padding on list screens for better visual consistency.
- Theme icon set migrated from Lucide to Phosphor for consistent iconography.
- Category screens: reactive detail updates, synced sheet tabs, standardized hero card radius, and cleaner empty states.
- Sub-category sheets hide expense/income tabs and use a clearer "Sub-category" title.
- Transaction deletion confirmation dialog standardized across the app.
- FAB (add button) visibility is more forgiving near the top edge of the shell.
- About page logo enlarged with an updated description.
- Accounts screen components modularized to enforce the design system.

### Fixed

- Resolved Google Fonts network exception in theme coverage tests.
- Fixed e2e test timeout caused by active stream listeners.
- Fixed empty state test assertions.
- Sub-category creation flow corrected and bottom sheet title updated.

### Docs

- Added `TRADEMARK.md` to protect brand identities.
- Overhauled README and TRADEMARK guidelines.

### CI & Chores

- CI no longer triggers on push to save GitHub Actions minutes.
- Reorganized and cleaned up `.gitignore`; ignored opencode/tui configs and private agent files.
- Updated launcher and branding assets.

## [v0.1.0-beta.1] - 2026-08-31

🎉 Initial Community Release — Poka CE has officially entered the Beta phase.

All core features are feature-complete and ready to be explored:

- **Transactions** — income, expense, and transfer tracking with split transaction support (header + item detail), real-time balance mutation, and hard-delete with reversal.
- **Budgets** — spending limits with monthly/weekly/yearly/custom periods and accurate progress deduction from transaction items.
- **Goals** — saving targets backed by auto-generated Goal pockets with transfer-based deposits.
- **Debts & Loans** — inter-personal cash flows with paired income/expense transactions and remaining balance tracking.
- **Recurring Transactions** — automatic bills that generate real transactions and shift their next date on app startup.
- **Accounts & Pockets** — parent accounts with sub-wallets and category restrictions.
- **Categories** — income/expense categories with sub-categories.
- **Dashboard, Reports, Settings, Onboarding & Backup** supporting the core experience.

> **⚠️ Important Note:** This version is still under testing. Deep edge cases (such as editing or deleting complex interconnected data) have not been fully verified. Unexpected bugs may occur — we recommend trying it with dummy data first, or regularly backing up your data from the Settings menu. Help us reach v1.0 by reporting bugs via the [Issues](https://github.com/getpoka/poka-ce/issues) tab.

[Unreleased]: https://github.com/getpoka/poka-ce/compare/v1.1.13...main
[v1.1.13]: https://github.com/getpoka/poka-ce/compare/v1.1.12...v1.1.13
[v1.1.2]: https://github.com/getpoka/poka-ce/compare/v1.1.1...v1.1.2
[v1.1.1]: https://github.com/getpoka/poka-ce/compare/v1.1.0...v1.1.1
[v1.1.0]: https://github.com/getpoka/poka-ce/compare/v1.0.2...v1.1.0
[v1.0.2]: https://github.com/getpoka/poka-ce/compare/v1.0.1...v1.0.2
[v1.0.1]: https://github.com/getpoka/poka-ce/compare/v1.0.0...v1.0.1
[v1.0.0]: https://github.com/getpoka/poka-ce/compare/v1.0.0-rc.2...v1.0.0
[v1.0.0-rc.2]: https://github.com/getpoka/poka-ce/compare/v1.0.0-rc.1...v1.0.0-rc.2
[v1.0.0-rc.1]: https://github.com/getpoka/poka-ce/compare/v0.1.0-beta.5...v1.0.0-rc.1
[v0.1.0-beta.5]: https://github.com/getpoka/poka-ce/compare/v0.1.0-beta.4...v0.1.0-beta.5
[v0.1.0-beta.4]: https://github.com/getpoka/poka-ce/compare/v0.1.0-beta.3...v0.1.0-beta.4
[v0.1.0-beta.3]: https://github.com/getpoka/poka-ce/compare/v0.1.0-beta.2...v0.1.0-beta.3
[v0.1.0-beta.2]: https://github.com/getpoka/poka-ce/compare/v0.1.0-beta.1...v0.1.0-beta.2
[v0.1.0-beta.1]: https://github.com/getpoka/poka-ce/releases/tag/v0.1.0-beta.1