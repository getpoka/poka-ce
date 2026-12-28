/// Translated labels for the type enums shown on badges.
library;

import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/i18n/strings.g.dart';

/// Translated label of an [AccountType].
extension AccountTypeLabel on AccountType {
  /// The label in the current app language.
  String get label => switch (this) {
    AccountType.assets => t.accounts.assets,
    AccountType.liability => t.accounts.liability,
    AccountType.goal => t.goals.goals,
  };
}

/// Translated label of a [CategoryType].
extension CategoryTypeLabel on CategoryType {
  /// The label in the current app language.
  String get label => switch (this) {
    CategoryType.income => t.categories.income,
    CategoryType.expense => t.categories.expense,
  };
}
