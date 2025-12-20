// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_cosmetics_preview_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetCosmeticsPreviewState {

 bool get enabled; EquippedCosmetics get cosmetics;
/// Create a copy of PetCosmeticsPreviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetCosmeticsPreviewStateCopyWith<PetCosmeticsPreviewState> get copyWith => _$PetCosmeticsPreviewStateCopyWithImpl<PetCosmeticsPreviewState>(this as PetCosmeticsPreviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetCosmeticsPreviewState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.cosmetics, cosmetics) || other.cosmetics == cosmetics));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,cosmetics);

@override
String toString() {
  return 'PetCosmeticsPreviewState(enabled: $enabled, cosmetics: $cosmetics)';
}


}

/// @nodoc
abstract mixin class $PetCosmeticsPreviewStateCopyWith<$Res>  {
  factory $PetCosmeticsPreviewStateCopyWith(PetCosmeticsPreviewState value, $Res Function(PetCosmeticsPreviewState) _then) = _$PetCosmeticsPreviewStateCopyWithImpl;
@useResult
$Res call({
 bool enabled, EquippedCosmetics cosmetics
});


$EquippedCosmeticsCopyWith<$Res> get cosmetics;

}
/// @nodoc
class _$PetCosmeticsPreviewStateCopyWithImpl<$Res>
    implements $PetCosmeticsPreviewStateCopyWith<$Res> {
  _$PetCosmeticsPreviewStateCopyWithImpl(this._self, this._then);

  final PetCosmeticsPreviewState _self;
  final $Res Function(PetCosmeticsPreviewState) _then;

/// Create a copy of PetCosmeticsPreviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? cosmetics = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,cosmetics: null == cosmetics ? _self.cosmetics : cosmetics // ignore: cast_nullable_to_non_nullable
as EquippedCosmetics,
  ));
}
/// Create a copy of PetCosmeticsPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquippedCosmeticsCopyWith<$Res> get cosmetics {
  
  return $EquippedCosmeticsCopyWith<$Res>(_self.cosmetics, (value) {
    return _then(_self.copyWith(cosmetics: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetCosmeticsPreviewState].
extension PetCosmeticsPreviewStatePatterns on PetCosmeticsPreviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetCosmeticsPreviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetCosmeticsPreviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetCosmeticsPreviewState value)  $default,){
final _that = this;
switch (_that) {
case _PetCosmeticsPreviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetCosmeticsPreviewState value)?  $default,){
final _that = this;
switch (_that) {
case _PetCosmeticsPreviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  EquippedCosmetics cosmetics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetCosmeticsPreviewState() when $default != null:
return $default(_that.enabled,_that.cosmetics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  EquippedCosmetics cosmetics)  $default,) {final _that = this;
switch (_that) {
case _PetCosmeticsPreviewState():
return $default(_that.enabled,_that.cosmetics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  EquippedCosmetics cosmetics)?  $default,) {final _that = this;
switch (_that) {
case _PetCosmeticsPreviewState() when $default != null:
return $default(_that.enabled,_that.cosmetics);case _:
  return null;

}
}

}

/// @nodoc


class _PetCosmeticsPreviewState implements PetCosmeticsPreviewState {
  const _PetCosmeticsPreviewState({required this.enabled, required this.cosmetics});
  

@override final  bool enabled;
@override final  EquippedCosmetics cosmetics;

/// Create a copy of PetCosmeticsPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetCosmeticsPreviewStateCopyWith<_PetCosmeticsPreviewState> get copyWith => __$PetCosmeticsPreviewStateCopyWithImpl<_PetCosmeticsPreviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetCosmeticsPreviewState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.cosmetics, cosmetics) || other.cosmetics == cosmetics));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,cosmetics);

@override
String toString() {
  return 'PetCosmeticsPreviewState(enabled: $enabled, cosmetics: $cosmetics)';
}


}

/// @nodoc
abstract mixin class _$PetCosmeticsPreviewStateCopyWith<$Res> implements $PetCosmeticsPreviewStateCopyWith<$Res> {
  factory _$PetCosmeticsPreviewStateCopyWith(_PetCosmeticsPreviewState value, $Res Function(_PetCosmeticsPreviewState) _then) = __$PetCosmeticsPreviewStateCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, EquippedCosmetics cosmetics
});


@override $EquippedCosmeticsCopyWith<$Res> get cosmetics;

}
/// @nodoc
class __$PetCosmeticsPreviewStateCopyWithImpl<$Res>
    implements _$PetCosmeticsPreviewStateCopyWith<$Res> {
  __$PetCosmeticsPreviewStateCopyWithImpl(this._self, this._then);

  final _PetCosmeticsPreviewState _self;
  final $Res Function(_PetCosmeticsPreviewState) _then;

/// Create a copy of PetCosmeticsPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? cosmetics = null,}) {
  return _then(_PetCosmeticsPreviewState(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,cosmetics: null == cosmetics ? _self.cosmetics : cosmetics // ignore: cast_nullable_to_non_nullable
as EquippedCosmetics,
  ));
}

/// Create a copy of PetCosmeticsPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquippedCosmeticsCopyWith<$Res> get cosmetics {
  
  return $EquippedCosmeticsCopyWith<$Res>(_self.cosmetics, (value) {
    return _then(_self.copyWith(cosmetics: value));
  });
}
}

// dart format on
