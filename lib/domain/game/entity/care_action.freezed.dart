// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'care_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionEffect {

 int get hungerDelta; int get dirtinessDelta; int get boredomDelta;
/// Create a copy of ActionEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<ActionEffect> get copyWith => _$ActionEffectCopyWithImpl<ActionEffect>(this as ActionEffect, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionEffect&&(identical(other.hungerDelta, hungerDelta) || other.hungerDelta == hungerDelta)&&(identical(other.dirtinessDelta, dirtinessDelta) || other.dirtinessDelta == dirtinessDelta)&&(identical(other.boredomDelta, boredomDelta) || other.boredomDelta == boredomDelta));
}


@override
int get hashCode => Object.hash(runtimeType,hungerDelta,dirtinessDelta,boredomDelta);

@override
String toString() {
  return 'ActionEffect(hungerDelta: $hungerDelta, dirtinessDelta: $dirtinessDelta, boredomDelta: $boredomDelta)';
}


}

/// @nodoc
abstract mixin class $ActionEffectCopyWith<$Res>  {
  factory $ActionEffectCopyWith(ActionEffect value, $Res Function(ActionEffect) _then) = _$ActionEffectCopyWithImpl;
@useResult
$Res call({
 int hungerDelta, int dirtinessDelta, int boredomDelta
});




}
/// @nodoc
class _$ActionEffectCopyWithImpl<$Res>
    implements $ActionEffectCopyWith<$Res> {
  _$ActionEffectCopyWithImpl(this._self, this._then);

  final ActionEffect _self;
  final $Res Function(ActionEffect) _then;

/// Create a copy of ActionEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hungerDelta = null,Object? dirtinessDelta = null,Object? boredomDelta = null,}) {
  return _then(_self.copyWith(
hungerDelta: null == hungerDelta ? _self.hungerDelta : hungerDelta // ignore: cast_nullable_to_non_nullable
as int,dirtinessDelta: null == dirtinessDelta ? _self.dirtinessDelta : dirtinessDelta // ignore: cast_nullable_to_non_nullable
as int,boredomDelta: null == boredomDelta ? _self.boredomDelta : boredomDelta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionEffect].
extension ActionEffectPatterns on ActionEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionEffect value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionEffect() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionEffect value)  $default,){
final _that = this;
switch (_that) {
case _ActionEffect():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionEffect value)?  $default,){
final _that = this;
switch (_that) {
case _ActionEffect() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int hungerDelta,  int dirtinessDelta,  int boredomDelta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionEffect() when $default != null:
return $default(_that.hungerDelta,_that.dirtinessDelta,_that.boredomDelta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int hungerDelta,  int dirtinessDelta,  int boredomDelta)  $default,) {final _that = this;
switch (_that) {
case _ActionEffect():
return $default(_that.hungerDelta,_that.dirtinessDelta,_that.boredomDelta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int hungerDelta,  int dirtinessDelta,  int boredomDelta)?  $default,) {final _that = this;
switch (_that) {
case _ActionEffect() when $default != null:
return $default(_that.hungerDelta,_that.dirtinessDelta,_that.boredomDelta);case _:
  return null;

}
}

}

/// @nodoc


class _ActionEffect implements ActionEffect {
  const _ActionEffect({required this.hungerDelta, required this.dirtinessDelta, required this.boredomDelta});
  

@override final  int hungerDelta;
@override final  int dirtinessDelta;
@override final  int boredomDelta;

/// Create a copy of ActionEffect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionEffectCopyWith<_ActionEffect> get copyWith => __$ActionEffectCopyWithImpl<_ActionEffect>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionEffect&&(identical(other.hungerDelta, hungerDelta) || other.hungerDelta == hungerDelta)&&(identical(other.dirtinessDelta, dirtinessDelta) || other.dirtinessDelta == dirtinessDelta)&&(identical(other.boredomDelta, boredomDelta) || other.boredomDelta == boredomDelta));
}


@override
int get hashCode => Object.hash(runtimeType,hungerDelta,dirtinessDelta,boredomDelta);

@override
String toString() {
  return 'ActionEffect(hungerDelta: $hungerDelta, dirtinessDelta: $dirtinessDelta, boredomDelta: $boredomDelta)';
}


}

/// @nodoc
abstract mixin class _$ActionEffectCopyWith<$Res> implements $ActionEffectCopyWith<$Res> {
  factory _$ActionEffectCopyWith(_ActionEffect value, $Res Function(_ActionEffect) _then) = __$ActionEffectCopyWithImpl;
@override @useResult
$Res call({
 int hungerDelta, int dirtinessDelta, int boredomDelta
});




}
/// @nodoc
class __$ActionEffectCopyWithImpl<$Res>
    implements _$ActionEffectCopyWith<$Res> {
  __$ActionEffectCopyWithImpl(this._self, this._then);

  final _ActionEffect _self;
  final $Res Function(_ActionEffect) _then;

/// Create a copy of ActionEffect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hungerDelta = null,Object? dirtinessDelta = null,Object? boredomDelta = null,}) {
  return _then(_ActionEffect(
hungerDelta: null == hungerDelta ? _self.hungerDelta : hungerDelta // ignore: cast_nullable_to_non_nullable
as int,dirtinessDelta: null == dirtinessDelta ? _self.dirtinessDelta : dirtinessDelta // ignore: cast_nullable_to_non_nullable
as int,boredomDelta: null == boredomDelta ? _self.boredomDelta : boredomDelta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ActionApplyResult {

 GameState get next; ActionEffect get applied; String? get noOpReason;
/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionApplyResultCopyWith<ActionApplyResult> get copyWith => _$ActionApplyResultCopyWithImpl<ActionApplyResult>(this as ActionApplyResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionApplyResult&&(identical(other.next, next) || other.next == next)&&(identical(other.applied, applied) || other.applied == applied)&&(identical(other.noOpReason, noOpReason) || other.noOpReason == noOpReason));
}


@override
int get hashCode => Object.hash(runtimeType,next,applied,noOpReason);

@override
String toString() {
  return 'ActionApplyResult(next: $next, applied: $applied, noOpReason: $noOpReason)';
}


}

/// @nodoc
abstract mixin class $ActionApplyResultCopyWith<$Res>  {
  factory $ActionApplyResultCopyWith(ActionApplyResult value, $Res Function(ActionApplyResult) _then) = _$ActionApplyResultCopyWithImpl;
@useResult
$Res call({
 GameState next, ActionEffect applied, String? noOpReason
});


$GameStateCopyWith<$Res> get next;$ActionEffectCopyWith<$Res> get applied;

}
/// @nodoc
class _$ActionApplyResultCopyWithImpl<$Res>
    implements $ActionApplyResultCopyWith<$Res> {
  _$ActionApplyResultCopyWithImpl(this._self, this._then);

  final ActionApplyResult _self;
  final $Res Function(ActionApplyResult) _then;

/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? next = null,Object? applied = null,Object? noOpReason = freezed,}) {
  return _then(_self.copyWith(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as GameState,applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as ActionEffect,noOpReason: freezed == noOpReason ? _self.noOpReason : noOpReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameStateCopyWith<$Res> get next {
  
  return $GameStateCopyWith<$Res>(_self.next, (value) {
    return _then(_self.copyWith(next: value));
  });
}/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<$Res> get applied {
  
  return $ActionEffectCopyWith<$Res>(_self.applied, (value) {
    return _then(_self.copyWith(applied: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionApplyResult].
extension ActionApplyResultPatterns on ActionApplyResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionApplyResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionApplyResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionApplyResult value)  $default,){
final _that = this;
switch (_that) {
case _ActionApplyResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionApplyResult value)?  $default,){
final _that = this;
switch (_that) {
case _ActionApplyResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameState next,  ActionEffect applied,  String? noOpReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionApplyResult() when $default != null:
return $default(_that.next,_that.applied,_that.noOpReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameState next,  ActionEffect applied,  String? noOpReason)  $default,) {final _that = this;
switch (_that) {
case _ActionApplyResult():
return $default(_that.next,_that.applied,_that.noOpReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameState next,  ActionEffect applied,  String? noOpReason)?  $default,) {final _that = this;
switch (_that) {
case _ActionApplyResult() when $default != null:
return $default(_that.next,_that.applied,_that.noOpReason);case _:
  return null;

}
}

}

/// @nodoc


class _ActionApplyResult implements ActionApplyResult {
  const _ActionApplyResult({required this.next, required this.applied, this.noOpReason});
  

@override final  GameState next;
@override final  ActionEffect applied;
@override final  String? noOpReason;

/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionApplyResultCopyWith<_ActionApplyResult> get copyWith => __$ActionApplyResultCopyWithImpl<_ActionApplyResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionApplyResult&&(identical(other.next, next) || other.next == next)&&(identical(other.applied, applied) || other.applied == applied)&&(identical(other.noOpReason, noOpReason) || other.noOpReason == noOpReason));
}


@override
int get hashCode => Object.hash(runtimeType,next,applied,noOpReason);

@override
String toString() {
  return 'ActionApplyResult(next: $next, applied: $applied, noOpReason: $noOpReason)';
}


}

/// @nodoc
abstract mixin class _$ActionApplyResultCopyWith<$Res> implements $ActionApplyResultCopyWith<$Res> {
  factory _$ActionApplyResultCopyWith(_ActionApplyResult value, $Res Function(_ActionApplyResult) _then) = __$ActionApplyResultCopyWithImpl;
@override @useResult
$Res call({
 GameState next, ActionEffect applied, String? noOpReason
});


@override $GameStateCopyWith<$Res> get next;@override $ActionEffectCopyWith<$Res> get applied;

}
/// @nodoc
class __$ActionApplyResultCopyWithImpl<$Res>
    implements _$ActionApplyResultCopyWith<$Res> {
  __$ActionApplyResultCopyWithImpl(this._self, this._then);

  final _ActionApplyResult _self;
  final $Res Function(_ActionApplyResult) _then;

/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? next = null,Object? applied = null,Object? noOpReason = freezed,}) {
  return _then(_ActionApplyResult(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as GameState,applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as ActionEffect,noOpReason: freezed == noOpReason ? _self.noOpReason : noOpReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameStateCopyWith<$Res> get next {
  
  return $GameStateCopyWith<$Res>(_self.next, (value) {
    return _then(_self.copyWith(next: value));
  });
}/// Create a copy of ActionApplyResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionEffectCopyWith<$Res> get applied {
  
  return $ActionEffectCopyWith<$Res>(_self.applied, (value) {
    return _then(_self.copyWith(applied: value));
  });
}
}

// dart format on
