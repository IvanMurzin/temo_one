import "package:freezed_annotation/freezed_annotation.dart";

part "progression_report.freezed.dart";

/// Runtime-only diagnostic report for time progression computation.
/// Not persisted, only in-memory for debugging/diagnostics.
@freezed
abstract class ProgressionReport with _$ProgressionReport {
  const factory ProgressionReport({
    required DateTime lastSeenUtcBefore,
    required DateTime nowUtc,
    required Duration rawDelta,
    required Duration appliedDelta,
    required bool wasClamped,
    required bool timeAnomalyDetected,
    required double maxDeltaHours,
  }) = _ProgressionReport;
}
