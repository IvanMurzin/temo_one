// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_appearance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetAppearance {

/// Palette ID (deterministic from seed)
 int get paletteId;/// Pattern ID (0 = none)
 int get patternId;/// Seed for pattern distribution/appearance variations
 int get appearanceSeed;/// Blush ID (0 = none)
 int get blushId;/// Style version (for future style system changes)
 int get styleVersion;
/// Create a copy of PetAppearance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetAppearanceCopyWith<PetAppearance> get copyWith => _$PetAppearanceCopyWithImpl<PetAppearance>(this as PetAppearance, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetAppearance&&(identical(other.paletteId, paletteId) || other.paletteId == paletteId)&&(identical(other.patternId, patternId) || other.patternId == patternId)&&(identical(other.appearanceSeed, appearanceSeed) || other.appearanceSeed == appearanceSeed)&&(identical(other.blushId, blushId) || other.blushId == blushId)&&(identical(other.styleVersion, styleVersion) || other.styleVersion == styleVersion));
}


@override
int get hashCode => Object.hash(runtimeType,paletteId,patternId,appearanceSeed,blushId,styleVersion);

@override
String toString() {
  return 'PetAppearance(paletteId: $paletteId, patternId: $patternId, appearanceSeed: $appearanceSeed, blushId: $blushId, styleVersion: $styleVersion)';
}


}

/// @nodoc
abstract mixin class $PetAppearanceCopyWith<$Res>  {
  factory $PetAppearanceCopyWith(PetAppearance value, $Res Function(PetAppearance) _then) = _$PetAppearanceCopyWithImpl;
@useResult
$Res call({
 int paletteId, int patternId, int appearanceSeed, int blushId, int styleVersion
});




}
/// @nodoc
class _$PetAppearanceCopyWithImpl<$Res>
    implements $PetAppearanceCopyWith<$Res> {
  _$PetAppearanceCopyWithImpl(this._self, this._then);

  final PetAppearance _self;
  final $Res Function(PetAppearance) _then;

/// Create a copy of PetAppearance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paletteId = null,Object? patternId = null,Object? appearanceSeed = null,Object? blushId = null,Object? styleVersion = null,}) {
  return _then(_self.copyWith(
paletteId: null == paletteId ? _self.paletteId : paletteId // ignore: cast_nullable_to_non_nullable
as int,patternId: null == patternId ? _self.patternId : patternId // ignore: cast_nullable_to_non_nullable
as int,appearanceSeed: null == appearanceSeed ? _self.appearanceSeed : appearanceSeed // ignore: cast_nullable_to_non_nullable
as int,blushId: null == blushId ? _self.blushId : blushId // ignore: cast_nullable_to_non_nullable
as int,styleVersion: null == styleVersion ? _self.styleVersion : styleVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetAppearance].
extension PetAppearancePatterns on PetAppearance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetAppearance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetAppearance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetAppearance value)  $default,){
final _that = this;
switch (_that) {
case _PetAppearance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetAppearance value)?  $default,){
final _that = this;
switch (_that) {
case _PetAppearance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int paletteId,  int patternId,  int appearanceSeed,  int blushId,  int styleVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetAppearance() when $default != null:
return $default(_that.paletteId,_that.patternId,_that.appearanceSeed,_that.blushId,_that.styleVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int paletteId,  int patternId,  int appearanceSeed,  int blushId,  int styleVersion)  $default,) {final _that = this;
switch (_that) {
case _PetAppearance():
return $default(_that.paletteId,_that.patternId,_that.appearanceSeed,_that.blushId,_that.styleVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int paletteId,  int patternId,  int appearanceSeed,  int blushId,  int styleVersion)?  $default,) {final _that = this;
switch (_that) {
case _PetAppearance() when $default != null:
return $default(_that.paletteId,_that.patternId,_that.appearanceSeed,_that.blushId,_that.styleVersion);case _:
  return null;

}
}

}

/// @nodoc


class _PetAppearance extends PetAppearance {
  const _PetAppearance({required this.paletteId, this.patternId = 0, required this.appearanceSeed, this.blushId = 0, this.styleVersion = 1}): super._();
  

/// Palette ID (deterministic from seed)
@override final  int paletteId;
/// Pattern ID (0 = none)
@override@JsonKey() final  int patternId;
/// Seed for pattern distribution/appearance variations
@override final  int appearanceSeed;
/// Blush ID (0 = none)
@override@JsonKey() final  int blushId;
/// Style version (for future style system changes)
@override@JsonKey() final  int styleVersion;

/// Create a copy of PetAppearance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetAppearanceCopyWith<_PetAppearance> get copyWith => __$PetAppearanceCopyWithImpl<_PetAppearance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetAppearance&&(identical(other.paletteId, paletteId) || other.paletteId == paletteId)&&(identical(other.patternId, patternId) || other.patternId == patternId)&&(identical(other.appearanceSeed, appearanceSeed) || other.appearanceSeed == appearanceSeed)&&(identical(other.blushId, blushId) || other.blushId == blushId)&&(identical(other.styleVersion, styleVersion) || other.styleVersion == styleVersion));
}


@override
int get hashCode => Object.hash(runtimeType,paletteId,patternId,appearanceSeed,blushId,styleVersion);

@override
String toString() {
  return 'PetAppearance(paletteId: $paletteId, patternId: $patternId, appearanceSeed: $appearanceSeed, blushId: $blushId, styleVersion: $styleVersion)';
}


}

/// @nodoc
abstract mixin class _$PetAppearanceCopyWith<$Res> implements $PetAppearanceCopyWith<$Res> {
  factory _$PetAppearanceCopyWith(_PetAppearance value, $Res Function(_PetAppearance) _then) = __$PetAppearanceCopyWithImpl;
@override @useResult
$Res call({
 int paletteId, int patternId, int appearanceSeed, int blushId, int styleVersion
});




}
/// @nodoc
class __$PetAppearanceCopyWithImpl<$Res>
    implements _$PetAppearanceCopyWith<$Res> {
  __$PetAppearanceCopyWithImpl(this._self, this._then);

  final _PetAppearance _self;
  final $Res Function(_PetAppearance) _then;

/// Create a copy of PetAppearance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paletteId = null,Object? patternId = null,Object? appearanceSeed = null,Object? blushId = null,Object? styleVersion = null,}) {
  return _then(_PetAppearance(
paletteId: null == paletteId ? _self.paletteId : paletteId // ignore: cast_nullable_to_non_nullable
as int,patternId: null == patternId ? _self.patternId : patternId // ignore: cast_nullable_to_non_nullable
as int,appearanceSeed: null == appearanceSeed ? _self.appearanceSeed : appearanceSeed // ignore: cast_nullable_to_non_nullable
as int,blushId: null == blushId ? _self.blushId : blushId // ignore: cast_nullable_to_non_nullable
as int,styleVersion: null == styleVersion ? _self.styleVersion : styleVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
