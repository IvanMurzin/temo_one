// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progression_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgressionReport {

 DateTime get lastSeenUtcBefore; DateTime get nowUtc; Duration get rawDelta; Duration get appliedDelta; bool get wasClamped; bool get timeAnomalyDetected; double get maxDeltaHours;
/// Create a copy of ProgressionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressionReportCopyWith<ProgressionReport> get copyWith => _$ProgressionReportCopyWithImpl<ProgressionReport>(this as ProgressionReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressionReport&&(identical(other.lastSeenUtcBefore, lastSeenUtcBefore) || other.lastSeenUtcBefore == lastSeenUtcBefore)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.rawDelta, rawDelta) || other.rawDelta == rawDelta)&&(identical(other.appliedDelta, appliedDelta) || other.appliedDelta == appliedDelta)&&(identical(other.wasClamped, wasClamped) || other.wasClamped == wasClamped)&&(identical(other.timeAnomalyDetected, timeAnomalyDetected) || other.timeAnomalyDetected == timeAnomalyDetected)&&(identical(other.maxDeltaHours, maxDeltaHours) || other.maxDeltaHours == maxDeltaHours));
}


@override
int get hashCode => Object.hash(runtimeType,lastSeenUtcBefore,nowUtc,rawDelta,appliedDelta,wasClamped,timeAnomalyDetected,maxDeltaHours);

@override
String toString() {
  return 'ProgressionReport(lastSeenUtcBefore: $lastSeenUtcBefore, nowUtc: $nowUtc, rawDelta: $rawDelta, appliedDelta: $appliedDelta, wasClamped: $wasClamped, timeAnomalyDetected: $timeAnomalyDetected, maxDeltaHours: $maxDeltaHours)';
}


}

/// @nodoc
abstract mixin class $ProgressionReportCopyWith<$Res>  {
  factory $ProgressionReportCopyWith(ProgressionReport value, $Res Function(ProgressionReport) _then) = _$ProgressionReportCopyWithImpl;
@useResult
$Res call({
 DateTime lastSeenUtcBefore, DateTime nowUtc, Duration rawDelta, Duration appliedDelta, bool wasClamped, bool timeAnomalyDetected, double maxDeltaHours
});




}
/// @nodoc
class _$ProgressionReportCopyWithImpl<$Res>
    implements $ProgressionReportCopyWith<$Res> {
  _$ProgressionReportCopyWithImpl(this._self, this._then);

  final ProgressionReport _self;
  final $Res Function(ProgressionReport) _then;

/// Create a copy of ProgressionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastSeenUtcBefore = null,Object? nowUtc = null,Object? rawDelta = null,Object? appliedDelta = null,Object? wasClamped = null,Object? timeAnomalyDetected = null,Object? maxDeltaHours = null,}) {
  return _then(_self.copyWith(
lastSeenUtcBefore: null == lastSeenUtcBefore ? _self.lastSeenUtcBefore : lastSeenUtcBefore // ignore: cast_nullable_to_non_nullable
as DateTime,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,rawDelta: null == rawDelta ? _self.rawDelta : rawDelta // ignore: cast_nullable_to_non_nullable
as Duration,appliedDelta: null == appliedDelta ? _self.appliedDelta : appliedDelta // ignore: cast_nullable_to_non_nullable
as Duration,wasClamped: null == wasClamped ? _self.wasClamped : wasClamped // ignore: cast_nullable_to_non_nullable
as bool,timeAnomalyDetected: null == timeAnomalyDetected ? _self.timeAnomalyDetected : timeAnomalyDetected // ignore: cast_nullable_to_non_nullable
as bool,maxDeltaHours: null == maxDeltaHours ? _self.maxDeltaHours : maxDeltaHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressionReport].
extension ProgressionReportPatterns on ProgressionReport {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressionReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressionReport() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressionReport value)  $default,){
final _that = this;
switch (_that) {
case _ProgressionReport():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressionReport value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressionReport() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime lastSeenUtcBefore,  DateTime nowUtc,  Duration rawDelta,  Duration appliedDelta,  bool wasClamped,  bool timeAnomalyDetected,  double maxDeltaHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressionReport() when $default != null:
return $default(_that.lastSeenUtcBefore,_that.nowUtc,_that.rawDelta,_that.appliedDelta,_that.wasClamped,_that.timeAnomalyDetected,_that.maxDeltaHours);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime lastSeenUtcBefore,  DateTime nowUtc,  Duration rawDelta,  Duration appliedDelta,  bool wasClamped,  bool timeAnomalyDetected,  double maxDeltaHours)  $default,) {final _that = this;
switch (_that) {
case _ProgressionReport():
return $default(_that.lastSeenUtcBefore,_that.nowUtc,_that.rawDelta,_that.appliedDelta,_that.wasClamped,_that.timeAnomalyDetected,_that.maxDeltaHours);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime lastSeenUtcBefore,  DateTime nowUtc,  Duration rawDelta,  Duration appliedDelta,  bool wasClamped,  bool timeAnomalyDetected,  double maxDeltaHours)?  $default,) {final _that = this;
switch (_that) {
case _ProgressionReport() when $default != null:
return $default(_that.lastSeenUtcBefore,_that.nowUtc,_that.rawDelta,_that.appliedDelta,_that.wasClamped,_that.timeAnomalyDetected,_that.maxDeltaHours);case _:
  return null;

}
}

}

/// @nodoc


class _ProgressionReport implements ProgressionReport {
  const _ProgressionReport({required this.lastSeenUtcBefore, required this.nowUtc, required this.rawDelta, required this.appliedDelta, required this.wasClamped, required this.timeAnomalyDetected, required this.maxDeltaHours});
  

@override final  DateTime lastSeenUtcBefore;
@override final  DateTime nowUtc;
@override final  Duration rawDelta;
@override final  Duration appliedDelta;
@override final  bool wasClamped;
@override final  bool timeAnomalyDetected;
@override final  double maxDeltaHours;

/// Create a copy of ProgressionReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressionReportCopyWith<_ProgressionReport> get copyWith => __$ProgressionReportCopyWithImpl<_ProgressionReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressionReport&&(identical(other.lastSeenUtcBefore, lastSeenUtcBefore) || other.lastSeenUtcBefore == lastSeenUtcBefore)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.rawDelta, rawDelta) || other.rawDelta == rawDelta)&&(identical(other.appliedDelta, appliedDelta) || other.appliedDelta == appliedDelta)&&(identical(other.wasClamped, wasClamped) || other.wasClamped == wasClamped)&&(identical(other.timeAnomalyDetected, timeAnomalyDetected) || other.timeAnomalyDetected == timeAnomalyDetected)&&(identical(other.maxDeltaHours, maxDeltaHours) || other.maxDeltaHours == maxDeltaHours));
}


@override
int get hashCode => Object.hash(runtimeType,lastSeenUtcBefore,nowUtc,rawDelta,appliedDelta,wasClamped,timeAnomalyDetected,maxDeltaHours);

@override
String toString() {
  return 'ProgressionReport(lastSeenUtcBefore: $lastSeenUtcBefore, nowUtc: $nowUtc, rawDelta: $rawDelta, appliedDelta: $appliedDelta, wasClamped: $wasClamped, timeAnomalyDetected: $timeAnomalyDetected, maxDeltaHours: $maxDeltaHours)';
}


}

/// @nodoc
abstract mixin class _$ProgressionReportCopyWith<$Res> implements $ProgressionReportCopyWith<$Res> {
  factory _$ProgressionReportCopyWith(_ProgressionReport value, $Res Function(_ProgressionReport) _then) = __$ProgressionReportCopyWithImpl;
@override @useResult
$Res call({
 DateTime lastSeenUtcBefore, DateTime nowUtc, Duration rawDelta, Duration appliedDelta, bool wasClamped, bool timeAnomalyDetected, double maxDeltaHours
});




}
/// @nodoc
class __$ProgressionReportCopyWithImpl<$Res>
    implements _$ProgressionReportCopyWith<$Res> {
  __$ProgressionReportCopyWithImpl(this._self, this._then);

  final _ProgressionReport _self;
  final $Res Function(_ProgressionReport) _then;

/// Create a copy of ProgressionReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastSeenUtcBefore = null,Object? nowUtc = null,Object? rawDelta = null,Object? appliedDelta = null,Object? wasClamped = null,Object? timeAnomalyDetected = null,Object? maxDeltaHours = null,}) {
  return _then(_ProgressionReport(
lastSeenUtcBefore: null == lastSeenUtcBefore ? _self.lastSeenUtcBefore : lastSeenUtcBefore // ignore: cast_nullable_to_non_nullable
as DateTime,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,rawDelta: null == rawDelta ? _self.rawDelta : rawDelta // ignore: cast_nullable_to_non_nullable
as Duration,appliedDelta: null == appliedDelta ? _self.appliedDelta : appliedDelta // ignore: cast_nullable_to_non_nullable
as Duration,wasClamped: null == wasClamped ? _self.wasClamped : wasClamped // ignore: cast_nullable_to_non_nullable
as bool,timeAnomalyDetected: null == timeAnomalyDetected ? _self.timeAnomalyDetected : timeAnomalyDetected // ignore: cast_nullable_to_non_nullable
as bool,maxDeltaHours: null == maxDeltaHours ? _self.maxDeltaHours : maxDeltaHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
