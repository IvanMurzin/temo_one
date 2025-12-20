// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_preview_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetPreviewState {

 bool get enabled; PetStates get states;
/// Create a copy of PetPreviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetPreviewStateCopyWith<PetPreviewState> get copyWith => _$PetPreviewStateCopyWithImpl<PetPreviewState>(this as PetPreviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetPreviewState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.states, states) || other.states == states));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,states);

@override
String toString() {
  return 'PetPreviewState(enabled: $enabled, states: $states)';
}


}

/// @nodoc
abstract mixin class $PetPreviewStateCopyWith<$Res>  {
  factory $PetPreviewStateCopyWith(PetPreviewState value, $Res Function(PetPreviewState) _then) = _$PetPreviewStateCopyWithImpl;
@useResult
$Res call({
 bool enabled, PetStates states
});


$PetStatesCopyWith<$Res> get states;

}
/// @nodoc
class _$PetPreviewStateCopyWithImpl<$Res>
    implements $PetPreviewStateCopyWith<$Res> {
  _$PetPreviewStateCopyWithImpl(this._self, this._then);

  final PetPreviewState _self;
  final $Res Function(PetPreviewState) _then;

/// Create a copy of PetPreviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? states = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as PetStates,
  ));
}
/// Create a copy of PetPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetStatesCopyWith<$Res> get states {
  
  return $PetStatesCopyWith<$Res>(_self.states, (value) {
    return _then(_self.copyWith(states: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetPreviewState].
extension PetPreviewStatePatterns on PetPreviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetPreviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetPreviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetPreviewState value)  $default,){
final _that = this;
switch (_that) {
case _PetPreviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetPreviewState value)?  $default,){
final _that = this;
switch (_that) {
case _PetPreviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  PetStates states)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetPreviewState() when $default != null:
return $default(_that.enabled,_that.states);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  PetStates states)  $default,) {final _that = this;
switch (_that) {
case _PetPreviewState():
return $default(_that.enabled,_that.states);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  PetStates states)?  $default,) {final _that = this;
switch (_that) {
case _PetPreviewState() when $default != null:
return $default(_that.enabled,_that.states);case _:
  return null;

}
}

}

/// @nodoc


class _PetPreviewState implements PetPreviewState {
  const _PetPreviewState({required this.enabled, required this.states});
  

@override final  bool enabled;
@override final  PetStates states;

/// Create a copy of PetPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetPreviewStateCopyWith<_PetPreviewState> get copyWith => __$PetPreviewStateCopyWithImpl<_PetPreviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetPreviewState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.states, states) || other.states == states));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,states);

@override
String toString() {
  return 'PetPreviewState(enabled: $enabled, states: $states)';
}


}

/// @nodoc
abstract mixin class _$PetPreviewStateCopyWith<$Res> implements $PetPreviewStateCopyWith<$Res> {
  factory _$PetPreviewStateCopyWith(_PetPreviewState value, $Res Function(_PetPreviewState) _then) = __$PetPreviewStateCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, PetStates states
});


@override $PetStatesCopyWith<$Res> get states;

}
/// @nodoc
class __$PetPreviewStateCopyWithImpl<$Res>
    implements _$PetPreviewStateCopyWith<$Res> {
  __$PetPreviewStateCopyWithImpl(this._self, this._then);

  final _PetPreviewState _self;
  final $Res Function(_PetPreviewState) _then;

/// Create a copy of PetPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? states = null,}) {
  return _then(_PetPreviewState(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as PetStates,
  ));
}

/// Create a copy of PetPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetStatesCopyWith<$Res> get states {
  
  return $PetStatesCopyWith<$Res>(_self.states, (value) {
    return _then(_self.copyWith(states: value));
  });
}
}

// dart format on
