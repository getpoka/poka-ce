// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notifier driving the spending calendar.
///
/// Recomputes the month heatmap, the selected day's transactions and its scheduled items whenever the
/// ledger, recurring schedules or debts change.

@ProviderFor(CalendarNotifier)
final calendarProvider = CalendarNotifierProvider._();

/// Notifier driving the spending calendar.
///
/// Recomputes the month heatmap, the selected day's transactions and its scheduled items whenever the
/// ledger, recurring schedules or debts change.
final class CalendarNotifierProvider extends $NotifierProvider<CalendarNotifier, CalendarState> {
  /// Notifier driving the spending calendar.
  ///
  /// Recomputes the month heatmap, the selected day's transactions and its scheduled items whenever the
  /// ledger, recurring schedules or debts change.
  CalendarNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarNotifierHash();

  @$internal
  @override
  CalendarNotifier create() => CalendarNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<CalendarState>(value));
  }
}

String _$calendarNotifierHash() => r'3a025812c5cc7bae73594c208d78994aed158125';

/// Notifier driving the spending calendar.
///
/// Recomputes the month heatmap, the selected day's transactions and its scheduled items whenever the
/// ledger, recurring schedules or debts change.

abstract class _$CalendarNotifier extends $Notifier<CalendarState> {
  CalendarState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalendarState, CalendarState>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<CalendarState, CalendarState>, CalendarState, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}
