import "package:freezed_annotation/freezed_annotation.dart";

import "../../../domain/game/entity/game_config.dart";

part "store_report.freezed.dart";

/// Runtime-only diagnostic report for store operations (buy/equip/unequip).
/// Not persisted, only in-memory for debugging/diagnostics.
@freezed
abstract class StoreReport with _$StoreReport {
  const factory StoreReport({
    required String operation, // "buy", "equip", or "unequip"
    required String itemId,
    required AccessorySlot slot,
    required int walletBefore,
    required int walletAfter,
    required bool success,
    String? errorMessage,
  }) = _StoreReport;
}

