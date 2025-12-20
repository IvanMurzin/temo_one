// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_anim_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetAnimParams {

 double get idleT;// 0..1 (idle animation phase)
 double get bob; double get breath; double get blink;
/// Create a copy of PetAnimParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetAnimParamsCopyWith<PetAnimParams> get copyWith => _$PetAnimParamsCopyWithImpl<PetAnimParams>(this as PetAnimParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetAnimParams&&(identical(other.idleT, idleT) || other.idleT == idleT)&&(identical(other.bob, bob) || other.bob == bob)&&(identical(other.breath, breath) || other.breath == breath)&&(identical(other.blink, blink) || other.blink == blink));
}


@override
int get hashCode => Object.hash(runtimeType,idleT,bob,breath,blink);

@override
String toString() {
  return 'PetAnimParams(idleT: $idleT, bob: $bob, breath: $breath, blink: $blink)';
}


}

/// @nodoc
abstract mixin class $PetAnimParamsCopyWith<$Res>  {
  factory $PetAnimParamsCopyWith(PetAnimParams value, $Res Function(PetAnimParams) _then) = _$PetAnimParamsCopyWithImpl;
@useResult
$Res call({
 double idleT, double bob, double breath, double blink
});




}
/// @nodoc
class _$PetAnimParamsCopyWithImpl<$Res>
    implements $PetAnimParamsCopyWith<$Res> {
  _$PetAnimParamsCopyWithImpl(this._self, this._then);

  final PetAnimParams _self;
  final $Res Function(PetAnimParams) _then;

/// Create a copy of PetAnimParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idleT = null,Object? bob = null,Object? breath = null,Object? blink = null,}) {
  return _then(_self.copyWith(
idleT: null == idleT ? _self.idleT : idleT // ignore: cast_nullable_to_non_nullable
as double,bob: null == bob ? _self.bob : bob // ignore: cast_nullable_to_non_nullable
as double,breath: null == breath ? _self.breath : breath // ignore: cast_nullable_to_non_nullable
as double,blink: null == blink ? _self.blink : blink // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PetAnimParams].
extension PetAnimParamsPatterns on PetAnimParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetAnimParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetAnimParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetAnimParams value)  $default,){
final _that = this;
switch (_that) {
case _PetAnimParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetAnimParams value)?  $default,){
final _that = this;
switch (_that) {
case _PetAnimParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double idleT,  double bob,  double breath,  double blink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetAnimParams() when $default != null:
return $default(_that.idleT,_that.bob,_that.breath,_that.blink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double idleT,  double bob,  double breath,  double blink)  $default,) {final _that = this;
switch (_that) {
case _PetAnimParams():
return $default(_that.idleT,_that.bob,_that.breath,_that.blink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double idleT,  double bob,  double breath,  double blink)?  $default,) {final _that = this;
switch (_that) {
case _PetAnimParams() when $default != null:
return $default(_that.idleT,_that.bob,_that.breath,_that.blink);case _:
  return null;

}
}

}

/// @nodoc


class _PetAnimParams implements PetAnimParams {
  const _PetAnimParams({required this.idleT, required this.bob, required this.breath, required this.blink});
  

@override final  double idleT;
// 0..1 (idle animation phase)
@override final  double bob;
@override final  double breath;
@override final  double blink;

/// Create a copy of PetAnimParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetAnimParamsCopyWith<_PetAnimParams> get copyWith => __$PetAnimParamsCopyWithImpl<_PetAnimParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetAnimParams&&(identical(other.idleT, idleT) || other.idleT == idleT)&&(identical(other.bob, bob) || other.bob == bob)&&(identical(other.breath, breath) || other.breath == breath)&&(identical(other.blink, blink) || other.blink == blink));
}


@override
int get hashCode => Object.hash(runtimeType,idleT,bob,breath,blink);

@override
String toString() {
  return 'PetAnimParams(idleT: $idleT, bob: $bob, breath: $breath, blink: $blink)';
}


}

/// @nodoc
abstract mixin class _$PetAnimParamsCopyWith<$Res> implements $PetAnimParamsCopyWith<$Res> {
  factory _$PetAnimParamsCopyWith(_PetAnimParams value, $Res Function(_PetAnimParams) _then) = __$PetAnimParamsCopyWithImpl;
@override @useResult
$Res call({
 double idleT, double bob, double breath, double blink
});




}
/// @nodoc
class __$PetAnimParamsCopyWithImpl<$Res>
    implements _$PetAnimParamsCopyWith<$Res> {
  __$PetAnimParamsCopyWithImpl(this._self, this._then);

  final _PetAnimParams _self;
  final $Res Function(_PetAnimParams) _then;

/// Create a copy of PetAnimParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idleT = null,Object? bob = null,Object? breath = null,Object? blink = null,}) {
  return _then(_PetAnimParams(
idleT: null == idleT ? _self.idleT : idleT // ignore: cast_nullable_to_non_nullable
as double,bob: null == bob ? _self.bob : bob // ignore: cast_nullable_to_non_nullable
as double,breath: null == breath ? _self.breath : breath // ignore: cast_nullable_to_non_nullable
as double,blink: null == blink ? _self.blink : blink // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
