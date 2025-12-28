import "package:freezed_annotation/freezed_annotation.dart";

part "store_report.freezed.dart";

/// Runtime-only diagnostic report for store operations (buy/equip).
/// Not persisted, only in-memory for debugging/diagnostics.
@freezed
abstract class StoreReport with _$StoreReport {
  const factory StoreReport({
    required String operation, // "buy" or "equip"
    required String itemId,
    required int walletBefore,
    required int walletAfter,
    required bool success,
    String? errorMessage,
  }) = _StoreReport;
}

