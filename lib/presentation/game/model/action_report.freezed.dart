// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionReport {

 CareActionType get actionType; DateTime get nowUtc; int get beforeHunger; int get beforeDirtiness; int get beforeBoredom; ActionEffect get baseEffect; ActionEffect get appliedEffect; String? get noOpReason; bool get commitPerformed;
/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionReportCopyWith<ActionReport> get copyWith => _$ActionReportCopyWithImpl<ActionReport>(this as ActionReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionReport&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.beforeHunger, beforeHunger) || other.beforeHunger == beforeHunger)&&(identical(other.beforeDirtiness, beforeDirtiness) || other.beforeDirtiness == beforeDirtiness)&&(identical(other.beforeBoredom, beforeBoredom) || other.beforeBoredom == beforeBoredom)&&(identical(other.baseEffect, baseEffect) || other.baseEffect == baseEffect)&&(identical(other.appliedEffect, appliedEffect) || other.appliedEffect == appliedEffect)&&(identical(other.noOpReason, noOpReason) || other.noOpReason == noOpReason)&&(identical(other.commitPerformed, commitPerformed) || other.commitPerformed == commitPerformed));
}


@override
int get hashCode => Object.hash(runtimeType,actionType,nowUtc,beforeHunger,beforeDirtiness,beforeBoredom,baseEffect,appliedEffect,noOpReason,commitPerformed);

@override
String toString() {
  return 'ActionReport(actionType: $actionType, nowUtc: $nowUtc, beforeHunger: $beforeHunger, beforeDirtiness: $beforeDirtiness, beforeBoredom: $beforeBoredom, baseEffect: $baseEffect, appliedEffect: $appliedEffect, noOpReason: $noOpReason, commitPerformed: $commitPerformed)';
}


}

/// @nodoc
abstract mixin class $ActionReportCopyWith<$Res>  {
  factory $ActionReportCopyWith(ActionReport value, $Res Function(ActionReport) _then) = _$ActionReportCopyWithImpl;
@useResult
$Res call({
 CareActionType actionType, DateTime nowUtc, int beforeHunger, int beforeDirtiness, int beforeBoredom, ActionEffect baseEffect, ActionEffect appliedEffect, String? noOpReason, bool commitPerformed
});


$ActionEffectCopyWith<$Res> get baseEffect;$ActionEffectCopyWith<$Res> get appliedEffect;

}
/// @nodoc
class _$ActionReportCopyWithImpl<$Res>
    implements $ActionReportCopyWith<$Res> {
  _$ActionReportCopyWithImpl(this._self, this._then);

  final ActionReport _self;
  final $Res Function(ActionReport) _then;

/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actionType = null,Object? nowUtc = null,Object? beforeHunger = null,Object? beforeDirtiness = null,Object? beforeBoredom = null,Object? baseEffect = null,Object? appliedEffect = null,Object? noOpReason = freezed,Object? commitPerformed = null,}) {
  return _then(_self.copyWith(
actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as CareActionType,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,beforeHunger: null == beforeHunger ? _self.beforeHunger : beforeHunger // ignore: cast_nullable_to_non_nullable
as int,beforeDirtiness: null == beforeDirtiness ? _self.beforeDirtiness : beforeDirtiness // ignore: cast_nullable_to_non_nullable
as int,beforeBoredom: null == beforeBoredom ? _self.beforeBoredom : beforeBoredom // ignore: cast_nullable_to_non_nullable
as int,baseEffect: null == baseEffect ? _self.baseEffect : baseEffect // ignore: cast_nullable_to_non_nullable
as ActionEffect,appliedEffect: null == appliedEffect ? _self.appliedEffect : appliedEffect // ignore: cast_nullable_to_non_nullable
as ActionEffect,noOpReason: freezed == noOpReason ? _self.noOpReason : noOpReason // ignore: cast_nullable_to_non_nullable
as String?,commitPerformed: null == commitPerformed ? _self.commitPerformed : commitPerformed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<$Res> get baseEffect {
  
  return $ActionEffectCopyWith<$Res>(_self.baseEffect, (value) {
    return _then(_self.copyWith(baseEffect: value));
  });
}/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<$Res> get appliedEffect {
  
  return $ActionEffectCopyWith<$Res>(_self.appliedEffect, (value) {
    return _then(_self.copyWith(appliedEffect: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionReport].
extension ActionReportPatterns on ActionReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionReport value)  $default,){
final _that = this;
switch (_that) {
case _ActionReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionReport value)?  $default,){
final _that = this;
switch (_that) {
case _ActionReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CareActionType actionType,  DateTime nowUtc,  int beforeHunger,  int beforeDirtiness,  int beforeBoredom,  ActionEffect baseEffect,  ActionEffect appliedEffect,  String? noOpReason,  bool commitPerformed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionReport() when $default != null:
return $default(_that.actionType,_that.nowUtc,_that.beforeHunger,_that.beforeDirtiness,_that.beforeBoredom,_that.baseEffect,_that.appliedEffect,_that.noOpReason,_that.commitPerformed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CareActionType actionType,  DateTime nowUtc,  int beforeHunger,  int beforeDirtiness,  int beforeBoredom,  ActionEffect baseEffect,  ActionEffect appliedEffect,  String? noOpReason,  bool commitPerformed)  $default,) {final _that = this;
switch (_that) {
case _ActionReport():
return $default(_that.actionType,_that.nowUtc,_that.beforeHunger,_that.beforeDirtiness,_that.beforeBoredom,_that.baseEffect,_that.appliedEffect,_that.noOpReason,_that.commitPerformed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CareActionType actionType,  DateTime nowUtc,  int beforeHunger,  int beforeDirtiness,  int beforeBoredom,  ActionEffect baseEffect,  ActionEffect appliedEffect,  String? noOpReason,  bool commitPerformed)?  $default,) {final _that = this;
switch (_that) {
case _ActionReport() when $default != null:
return $default(_that.actionType,_that.nowUtc,_that.beforeHunger,_that.beforeDirtiness,_that.beforeBoredom,_that.baseEffect,_that.appliedEffect,_that.noOpReason,_that.commitPerformed);case _:
  return null;

}
}

}

/// @nodoc


class _ActionReport implements ActionReport {
  const _ActionReport({required this.actionType, required this.nowUtc, required this.beforeHunger, required this.beforeDirtiness, required this.beforeBoredom, required this.baseEffect, required this.appliedEffect, this.noOpReason, required this.commitPerformed});
  

@override final  CareActionType actionType;
@override final  DateTime nowUtc;
@override final  int beforeHunger;
@override final  int beforeDirtiness;
@override final  int beforeBoredom;
@override final  ActionEffect baseEffect;
@override final  ActionEffect appliedEffect;
@override final  String? noOpReason;
@override final  bool commitPerformed;

/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionReportCopyWith<_ActionReport> get copyWith => __$ActionReportCopyWithImpl<_ActionReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionReport&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.beforeHunger, beforeHunger) || other.beforeHunger == beforeHunger)&&(identical(other.beforeDirtiness, beforeDirtiness) || other.beforeDirtiness == beforeDirtiness)&&(identical(other.beforeBoredom, beforeBoredom) || other.beforeBoredom == beforeBoredom)&&(identical(other.baseEffect, baseEffect) || other.baseEffect == baseEffect)&&(identical(other.appliedEffect, appliedEffect) || other.appliedEffect == appliedEffect)&&(identical(other.noOpReason, noOpReason) || other.noOpReason == noOpReason)&&(identical(other.commitPerformed, commitPerformed) || other.commitPerformed == commitPerformed));
}


@override
int get hashCode => Object.hash(runtimeType,actionType,nowUtc,beforeHunger,beforeDirtiness,beforeBoredom,baseEffect,appliedEffect,noOpReason,commitPerformed);

@override
String toString() {
  return 'ActionReport(actionType: $actionType, nowUtc: $nowUtc, beforeHunger: $beforeHunger, beforeDirtiness: $beforeDirtiness, beforeBoredom: $beforeBoredom, baseEffect: $baseEffect, appliedEffect: $appliedEffect, noOpReason: $noOpReason, commitPerformed: $commitPerformed)';
}


}

/// @nodoc
abstract mixin class _$ActionReportCopyWith<$Res> implements $ActionReportCopyWith<$Res> {
  factory _$ActionReportCopyWith(_ActionReport value, $Res Function(_ActionReport) _then) = __$ActionReportCopyWithImpl;
@override @useResult
$Res call({
 CareActionType actionType, DateTime nowUtc, int beforeHunger, int beforeDirtiness, int beforeBoredom, ActionEffect baseEffect, ActionEffect appliedEffect, String? noOpReason, bool commitPerformed
});


@override $ActionEffectCopyWith<$Res> get baseEffect;@override $ActionEffectCopyWith<$Res> get appliedEffect;

}
/// @nodoc
class __$ActionReportCopyWithImpl<$Res>
    implements _$ActionReportCopyWith<$Res> {
  __$ActionReportCopyWithImpl(this._self, this._then);

  final _ActionReport _self;
  final $Res Function(_ActionReport) _then;

/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actionType = null,Object? nowUtc = null,Object? beforeHunger = null,Object? beforeDirtiness = null,Object? beforeBoredom = null,Object? baseEffect = null,Object? appliedEffect = null,Object? noOpReason = freezed,Object? commitPerformed = null,}) {
  return _then(_ActionReport(
actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as CareActionType,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,beforeHunger: null == beforeHunger ? _self.beforeHunger : beforeHunger // ignore: cast_nullable_to_non_nullable
as int,beforeDirtiness: null == beforeDirtiness ? _self.beforeDirtiness : beforeDirtiness // ignore: cast_nullable_to_non_nullable
as int,beforeBoredom: null == beforeBoredom ? _self.beforeBoredom : beforeBoredom // ignore: cast_nullable_to_non_nullable
as int,baseEffect: null == baseEffect ? _self.baseEffect : baseEffect // ignore: cast_nullable_to_non_nullable
as ActionEffect,appliedEffect: null == appliedEffect ? _self.appliedEffect : appliedEffect // ignore: cast_nullable_to_non_nullable
as ActionEffect,noOpReason: freezed == noOpReason ? _self.noOpReason : noOpReason // ignore: cast_nullable_to_non_nullable
as String?,commitPerformed: null == commitPerformed ? _self.commitPerformed : commitPerformed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<$Res> get baseEffect {
  
  return $ActionEffectCopyWith<$Res>(_self.baseEffect, (value) {
    return _then(_self.copyWith(baseEffect: value));
  });
}/// Create a copy of ActionReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<$Res> get appliedEffect {
  
  return $ActionEffectCopyWith<$Res>(_self.appliedEffect, (value) {
    return _then(_self.copyWith(appliedEffect: value));
  });
}
}

// dart format on
