// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reward_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RewardReport {

 MiniGameOutcome get outcome; int get softDelta; int get walletBefore; int get walletAfter; DateTime get nowUtc; bool get commitPerformed;
/// Create a copy of RewardReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardReportCopyWith<RewardReport> get copyWith => _$RewardReportCopyWithImpl<RewardReport>(this as RewardReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardReport&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.softDelta, softDelta) || other.softDelta == softDelta)&&(identical(other.walletBefore, walletBefore) || other.walletBefore == walletBefore)&&(identical(other.walletAfter, walletAfter) || other.walletAfter == walletAfter)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.commitPerformed, commitPerformed) || other.commitPerformed == commitPerformed));
}


@override
int get hashCode => Object.hash(runtimeType,outcome,softDelta,walletBefore,walletAfter,nowUtc,commitPerformed);

@override
String toString() {
  return 'RewardReport(outcome: $outcome, softDelta: $softDelta, walletBefore: $walletBefore, walletAfter: $walletAfter, nowUtc: $nowUtc, commitPerformed: $commitPerformed)';
}


}

/// @nodoc
abstract mixin class $RewardReportCopyWith<$Res>  {
  factory $RewardReportCopyWith(RewardReport value, $Res Function(RewardReport) _then) = _$RewardReportCopyWithImpl;
@useResult
$Res call({
 MiniGameOutcome outcome, int softDelta, int walletBefore, int walletAfter, DateTime nowUtc, bool commitPerformed
});


$MiniGameOutcomeCopyWith<$Res> get outcome;

}
/// @nodoc
class _$RewardReportCopyWithImpl<$Res>
    implements $RewardReportCopyWith<$Res> {
  _$RewardReportCopyWithImpl(this._self, this._then);

  final RewardReport _self;
  final $Res Function(RewardReport) _then;

/// Create a copy of RewardReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outcome = null,Object? softDelta = null,Object? walletBefore = null,Object? walletAfter = null,Object? nowUtc = null,Object? commitPerformed = null,}) {
  return _then(_self.copyWith(
outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as MiniGameOutcome,softDelta: null == softDelta ? _self.softDelta : softDelta // ignore: cast_nullable_to_non_nullable
as int,walletBefore: null == walletBefore ? _self.walletBefore : walletBefore // ignore: cast_nullable_to_non_nullable
as int,walletAfter: null == walletAfter ? _self.walletAfter : walletAfter // ignore: cast_nullable_to_non_nullable
as int,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,commitPerformed: null == commitPerformed ? _self.commitPerformed : commitPerformed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of RewardReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MiniGameOutcomeCopyWith<$Res> get outcome {
  
  return $MiniGameOutcomeCopyWith<$Res>(_self.outcome, (value) {
    return _then(_self.copyWith(outcome: value));
  });
}
}


/// Adds pattern-matching-related methods to [RewardReport].
extension RewardReportPatterns on RewardReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardReport value)  $default,){
final _that = this;
switch (_that) {
case _RewardReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardReport value)?  $default,){
final _that = this;
switch (_that) {
case _RewardReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MiniGameOutcome outcome,  int softDelta,  int walletBefore,  int walletAfter,  DateTime nowUtc,  bool commitPerformed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardReport() when $default != null:
return $default(_that.outcome,_that.softDelta,_that.walletBefore,_that.walletAfter,_that.nowUtc,_that.commitPerformed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MiniGameOutcome outcome,  int softDelta,  int walletBefore,  int walletAfter,  DateTime nowUtc,  bool commitPerformed)  $default,) {final _that = this;
switch (_that) {
case _RewardReport():
return $default(_that.outcome,_that.softDelta,_that.walletBefore,_that.walletAfter,_that.nowUtc,_that.commitPerformed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MiniGameOutcome outcome,  int softDelta,  int walletBefore,  int walletAfter,  DateTime nowUtc,  bool commitPerformed)?  $default,) {final _that = this;
switch (_that) {
case _RewardReport() when $default != null:
return $default(_that.outcome,_that.softDelta,_that.walletBefore,_that.walletAfter,_that.nowUtc,_that.commitPerformed);case _:
  return null;

}
}

}

/// @nodoc


class _RewardReport implements RewardReport {
  const _RewardReport({required this.outcome, required this.softDelta, required this.walletBefore, required this.walletAfter, required this.nowUtc, required this.commitPerformed});
  

@override final  MiniGameOutcome outcome;
@override final  int softDelta;
@override final  int walletBefore;
@override final  int walletAfter;
@override final  DateTime nowUtc;
@override final  bool commitPerformed;

/// Create a copy of RewardReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardReportCopyWith<_RewardReport> get copyWith => __$RewardReportCopyWithImpl<_RewardReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardReport&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.softDelta, softDelta) || other.softDelta == softDelta)&&(identical(other.walletBefore, walletBefore) || other.walletBefore == walletBefore)&&(identical(other.walletAfter, walletAfter) || other.walletAfter == walletAfter)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.commitPerformed, commitPerformed) || other.commitPerformed == commitPerformed));
}


@override
int get hashCode => Object.hash(runtimeType,outcome,softDelta,walletBefore,walletAfter,nowUtc,commitPerformed);

@override
String toString() {
  return 'RewardReport(outcome: $outcome, softDelta: $softDelta, walletBefore: $walletBefore, walletAfter: $walletAfter, nowUtc: $nowUtc, commitPerformed: $commitPerformed)';
}


}

/// @nodoc
abstract mixin class _$RewardReportCopyWith<$Res> implements $RewardReportCopyWith<$Res> {
  factory _$RewardReportCopyWith(_RewardReport value, $Res Function(_RewardReport) _then) = __$RewardReportCopyWithImpl;
@override @useResult
$Res call({
 MiniGameOutcome outcome, int softDelta, int walletBefore, int walletAfter, DateTime nowUtc, bool commitPerformed
});


@override $MiniGameOutcomeCopyWith<$Res> get outcome;

}
/// @nodoc
class __$RewardReportCopyWithImpl<$Res>
    implements _$RewardReportCopyWith<$Res> {
  __$RewardReportCopyWithImpl(this._self, this._then);

  final _RewardReport _self;
  final $Res Function(_RewardReport) _then;

/// Create a copy of RewardReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outcome = null,Object? softDelta = null,Object? walletBefore = null,Object? walletAfter = null,Object? nowUtc = null,Object? commitPerformed = null,}) {
  return _then(_RewardReport(
outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as MiniGameOutcome,softDelta: null == softDelta ? _self.softDelta : softDelta // ignore: cast_nullable_to_non_nullable
as int,walletBefore: null == walletBefore ? _self.walletBefore : walletBefore // ignore: cast_nullable_to_non_nullable
as int,walletAfter: null == walletAfter ? _self.walletAfter : walletAfter // ignore: cast_nullable_to_non_nullable
as int,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,commitPerformed: null == commitPerformed ? _self.commitPerformed : commitPerformed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of RewardReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MiniGameOutcomeCopyWith<$Res> get outcome {
  
  return $MiniGameOutcomeCopyWith<$Res>(_self.outcome, (value) {
    return _then(_self.copyWith(outcome: value));
  });
}
}

// dart format on
