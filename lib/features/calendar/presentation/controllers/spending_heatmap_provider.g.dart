// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spending_heatmap_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the rolling one-year expense heatmap shown on the reports page.
///
/// Recomputes whenever the ledger changes; it ignores the report period selector on purpose so the
/// grid always covers the last 12 months.

@ProviderFor(spendingHeatmap)
final spendingHeatmapProvider = SpendingHeatmapProvider._();

/// Provides the rolling one-year expense heatmap shown on the reports page.
///
/// Recomputes whenever the ledger changes; it ignores the report period selector on purpose so the
/// grid always covers the last 12 months.

final class SpendingHeatmapProvider
    extends $FunctionalProvider<SpendingHeatmapData, SpendingHeatmapData, SpendingHeatmapData>
    with $Provider<SpendingHeatmapData> {
  /// Provides the rolling one-year expense heatmap shown on the reports page.
  ///
  /// Recomputes whenever the ledger changes; it ignores the report period selector on purpose so the
  /// grid always covers the last 12 months.
  SpendingHeatmapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spendingHeatmapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spendingHeatmapHash();

  @$internal
  @override
  $ProviderElement<SpendingHeatmapData> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SpendingHeatmapData create(Ref ref) {
    return spendingHeatmap(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SpendingHeatmapData value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SpendingHeatmapData>(value));
  }
}

String _$spendingHeatmapHash() => r'08c48748a5221aa1906920aa5d7ea2cd275be18f';
