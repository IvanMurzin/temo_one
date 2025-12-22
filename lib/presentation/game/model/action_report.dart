import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/game/entity/care_action.dart";

part "action_report.freezed.dart";

/// Runtime-only diagnostic report for care action computation.
/// Not persisted, only in-memory for debugging/diagnostics.
@freezed
abstract class ActionReport with _$ActionReport {
  const factory ActionReport({
    required CareActionType actionType,
    required DateTime nowUtc,
    required int beforeHunger,
    required int beforeDirtiness,
    required int beforeBoredom,
    required ActionEffect baseEffect,
    required ActionEffect appliedEffect,
    String? noOpReason,
    required bool commitPerformed,
  }) = _ActionReport;
}
