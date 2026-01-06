// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_dna.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetMorphology {

 BodyShape get bodyShape;/// "mukha": big head (1.0 normal, 1.2 cuter)
 double get headScale; double get chubbiness; EarType get earType; double get earSize;/// -1..1 ear tilt
 double get earAngle;/// paws
 PawType get pawType; double get limbLength; double get limbThickness;/// tail
 TailType get tailType; double get tailLength;/// 0..1 degree of "curl"
 double get tailCurl;
/// Create a copy of PetMorphology
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetMorphologyCopyWith<PetMorphology> get copyWith => _$PetMorphologyCopyWithImpl<PetMorphology>(this as PetMorphology, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetMorphology&&(identical(other.bodyShape, bodyShape) || other.bodyShape == bodyShape)&&(identical(other.headScale, headScale) || other.headScale == headScale)&&(identical(other.chubbiness, chubbiness) || other.chubbiness == chubbiness)&&(identical(other.earType, earType) || other.earType == earType)&&(identical(other.earSize, earSize) || other.earSize == earSize)&&(identical(other.earAngle, earAngle) || other.earAngle == earAngle)&&(identical(other.pawType, pawType) || other.pawType == pawType)&&(identical(other.limbLength, limbLength) || other.limbLength == limbLength)&&(identical(other.limbThickness, limbThickness) || other.limbThickness == limbThickness)&&(identical(other.tailType, tailType) || other.tailType == tailType)&&(identical(other.tailLength, tailLength) || other.tailLength == tailLength)&&(identical(other.tailCurl, tailCurl) || other.tailCurl == tailCurl));
}


@override
int get hashCode => Object.hash(runtimeType,bodyShape,headScale,chubbiness,earType,earSize,earAngle,pawType,limbLength,limbThickness,tailType,tailLength,tailCurl);

@override
String toString() {
  return 'PetMorphology(bodyShape: $bodyShape, headScale: $headScale, chubbiness: $chubbiness, earType: $earType, earSize: $earSize, earAngle: $earAngle, pawType: $pawType, limbLength: $limbLength, limbThickness: $limbThickness, tailType: $tailType, tailLength: $tailLength, tailCurl: $tailCurl)';
}


}

/// @nodoc
abstract mixin class $PetMorphologyCopyWith<$Res>  {
  factory $PetMorphologyCopyWith(PetMorphology value, $Res Function(PetMorphology) _then) = _$PetMorphologyCopyWithImpl;
@useResult
$Res call({
 BodyShape bodyShape, double headScale, double chubbiness, EarType earType, double earSize, double earAngle, PawType pawType, double limbLength, double limbThickness, TailType tailType, double tailLength, double tailCurl
});




}
/// @nodoc
class _$PetMorphologyCopyWithImpl<$Res>
    implements $PetMorphologyCopyWith<$Res> {
  _$PetMorphologyCopyWithImpl(this._self, this._then);

  final PetMorphology _self;
  final $Res Function(PetMorphology) _then;

/// Create a copy of PetMorphology
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bodyShape = null,Object? headScale = null,Object? chubbiness = null,Object? earType = null,Object? earSize = null,Object? earAngle = null,Object? pawType = null,Object? limbLength = null,Object? limbThickness = null,Object? tailType = null,Object? tailLength = null,Object? tailCurl = null,}) {
  return _then(_self.copyWith(
bodyShape: null == bodyShape ? _self.bodyShape : bodyShape // ignore: cast_nullable_to_non_nullable
as BodyShape,headScale: null == headScale ? _self.headScale : headScale // ignore: cast_nullable_to_non_nullable
as double,chubbiness: null == chubbiness ? _self.chubbiness : chubbiness // ignore: cast_nullable_to_non_nullable
as double,earType: null == earType ? _self.earType : earType // ignore: cast_nullable_to_non_nullable
as EarType,earSize: null == earSize ? _self.earSize : earSize // ignore: cast_nullable_to_non_nullable
as double,earAngle: null == earAngle ? _self.earAngle : earAngle // ignore: cast_nullable_to_non_nullable
as double,pawType: null == pawType ? _self.pawType : pawType // ignore: cast_nullable_to_non_nullable
as PawType,limbLength: null == limbLength ? _self.limbLength : limbLength // ignore: cast_nullable_to_non_nullable
as double,limbThickness: null == limbThickness ? _self.limbThickness : limbThickness // ignore: cast_nullable_to_non_nullable
as double,tailType: null == tailType ? _self.tailType : tailType // ignore: cast_nullable_to_non_nullable
as TailType,tailLength: null == tailLength ? _self.tailLength : tailLength // ignore: cast_nullable_to_non_nullable
as double,tailCurl: null == tailCurl ? _self.tailCurl : tailCurl // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PetMorphology].
extension PetMorphologyPatterns on PetMorphology {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetMorphology value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetMorphology() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetMorphology value)  $default,){
final _that = this;
switch (_that) {
case _PetMorphology():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetMorphology value)?  $default,){
final _that = this;
switch (_that) {
case _PetMorphology() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BodyShape bodyShape,  double headScale,  double chubbiness,  EarType earType,  double earSize,  double earAngle,  PawType pawType,  double limbLength,  double limbThickness,  TailType tailType,  double tailLength,  double tailCurl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetMorphology() when $default != null:
return $default(_that.bodyShape,_that.headScale,_that.chubbiness,_that.earType,_that.earSize,_that.earAngle,_that.pawType,_that.limbLength,_that.limbThickness,_that.tailType,_that.tailLength,_that.tailCurl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BodyShape bodyShape,  double headScale,  double chubbiness,  EarType earType,  double earSize,  double earAngle,  PawType pawType,  double limbLength,  double limbThickness,  TailType tailType,  double tailLength,  double tailCurl)  $default,) {final _that = this;
switch (_that) {
case _PetMorphology():
return $default(_that.bodyShape,_that.headScale,_that.chubbiness,_that.earType,_that.earSize,_that.earAngle,_that.pawType,_that.limbLength,_that.limbThickness,_that.tailType,_that.tailLength,_that.tailCurl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BodyShape bodyShape,  double headScale,  double chubbiness,  EarType earType,  double earSize,  double earAngle,  PawType pawType,  double limbLength,  double limbThickness,  TailType tailType,  double tailLength,  double tailCurl)?  $default,) {final _that = this;
switch (_that) {
case _PetMorphology() when $default != null:
return $default(_that.bodyShape,_that.headScale,_that.chubbiness,_that.earType,_that.earSize,_that.earAngle,_that.pawType,_that.limbLength,_that.limbThickness,_that.tailType,_that.tailLength,_that.tailCurl);case _:
  return null;

}
}

}

/// @nodoc


class _PetMorphology extends PetMorphology {
  const _PetMorphology({this.bodyShape = BodyShape.blob, this.headScale = 1.15, this.chubbiness = 1.0, this.earType = EarType.triangle, this.earSize = 1.0, this.earAngle = 0.0, this.pawType = PawType.simple, this.limbLength = 1.0, this.limbThickness = 1.0, this.tailType = TailType.short, this.tailLength = 1.0, this.tailCurl = 0.2}): super._();
  

@override@JsonKey() final  BodyShape bodyShape;
/// "mukha": big head (1.0 normal, 1.2 cuter)
@override@JsonKey() final  double headScale;
@override@JsonKey() final  double chubbiness;
@override@JsonKey() final  EarType earType;
@override@JsonKey() final  double earSize;
/// -1..1 ear tilt
@override@JsonKey() final  double earAngle;
/// paws
@override@JsonKey() final  PawType pawType;
@override@JsonKey() final  double limbLength;
@override@JsonKey() final  double limbThickness;
/// tail
@override@JsonKey() final  TailType tailType;
@override@JsonKey() final  double tailLength;
/// 0..1 degree of "curl"
@override@JsonKey() final  double tailCurl;

/// Create a copy of PetMorphology
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetMorphologyCopyWith<_PetMorphology> get copyWith => __$PetMorphologyCopyWithImpl<_PetMorphology>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetMorphology&&(identical(other.bodyShape, bodyShape) || other.bodyShape == bodyShape)&&(identical(other.headScale, headScale) || other.headScale == headScale)&&(identical(other.chubbiness, chubbiness) || other.chubbiness == chubbiness)&&(identical(other.earType, earType) || other.earType == earType)&&(identical(other.earSize, earSize) || other.earSize == earSize)&&(identical(other.earAngle, earAngle) || other.earAngle == earAngle)&&(identical(other.pawType, pawType) || other.pawType == pawType)&&(identical(other.limbLength, limbLength) || other.limbLength == limbLength)&&(identical(other.limbThickness, limbThickness) || other.limbThickness == limbThickness)&&(identical(other.tailType, tailType) || other.tailType == tailType)&&(identical(other.tailLength, tailLength) || other.tailLength == tailLength)&&(identical(other.tailCurl, tailCurl) || other.tailCurl == tailCurl));
}


@override
int get hashCode => Object.hash(runtimeType,bodyShape,headScale,chubbiness,earType,earSize,earAngle,pawType,limbLength,limbThickness,tailType,tailLength,tailCurl);

@override
String toString() {
  return 'PetMorphology(bodyShape: $bodyShape, headScale: $headScale, chubbiness: $chubbiness, earType: $earType, earSize: $earSize, earAngle: $earAngle, pawType: $pawType, limbLength: $limbLength, limbThickness: $limbThickness, tailType: $tailType, tailLength: $tailLength, tailCurl: $tailCurl)';
}


}

/// @nodoc
abstract mixin class _$PetMorphologyCopyWith<$Res> implements $PetMorphologyCopyWith<$Res> {
  factory _$PetMorphologyCopyWith(_PetMorphology value, $Res Function(_PetMorphology) _then) = __$PetMorphologyCopyWithImpl;
@override @useResult
$Res call({
 BodyShape bodyShape, double headScale, double chubbiness, EarType earType, double earSize, double earAngle, PawType pawType, double limbLength, double limbThickness, TailType tailType, double tailLength, double tailCurl
});




}
/// @nodoc
class __$PetMorphologyCopyWithImpl<$Res>
    implements _$PetMorphologyCopyWith<$Res> {
  __$PetMorphologyCopyWithImpl(this._self, this._then);

  final _PetMorphology _self;
  final $Res Function(_PetMorphology) _then;

/// Create a copy of PetMorphology
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bodyShape = null,Object? headScale = null,Object? chubbiness = null,Object? earType = null,Object? earSize = null,Object? earAngle = null,Object? pawType = null,Object? limbLength = null,Object? limbThickness = null,Object? tailType = null,Object? tailLength = null,Object? tailCurl = null,}) {
  return _then(_PetMorphology(
bodyShape: null == bodyShape ? _self.bodyShape : bodyShape // ignore: cast_nullable_to_non_nullable
as BodyShape,headScale: null == headScale ? _self.headScale : headScale // ignore: cast_nullable_to_non_nullable
as double,chubbiness: null == chubbiness ? _self.chubbiness : chubbiness // ignore: cast_nullable_to_non_nullable
as double,earType: null == earType ? _self.earType : earType // ignore: cast_nullable_to_non_nullable
as EarType,earSize: null == earSize ? _self.earSize : earSize // ignore: cast_nullable_to_non_nullable
as double,earAngle: null == earAngle ? _self.earAngle : earAngle // ignore: cast_nullable_to_non_nullable
as double,pawType: null == pawType ? _self.pawType : pawType // ignore: cast_nullable_to_non_nullable
as PawType,limbLength: null == limbLength ? _self.limbLength : limbLength // ignore: cast_nullable_to_non_nullable
as double,limbThickness: null == limbThickness ? _self.limbThickness : limbThickness // ignore: cast_nullable_to_non_nullable
as double,tailType: null == tailType ? _self.tailType : tailType // ignore: cast_nullable_to_non_nullable
as TailType,tailLength: null == tailLength ? _self.tailLength : tailLength // ignore: cast_nullable_to_non_nullable
as double,tailCurl: null == tailCurl ? _self.tailCurl : tailCurl // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$PetFaceDna {

 EyeType get eyeType; double get eyeSize;/// 0.8..1.2 distance between eyes
 double get eyeSpacing;/// -1..1 eye tilt
 double get eyeTilt; NoseType get noseType; MouthType get mouthType; CheekType get cheekType; MuzzleType get muzzleType;/// 0..1 how big the "muzzle" (oval muzzle)
 double get muzzleSize;
/// Create a copy of PetFaceDna
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetFaceDnaCopyWith<PetFaceDna> get copyWith => _$PetFaceDnaCopyWithImpl<PetFaceDna>(this as PetFaceDna, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetFaceDna&&(identical(other.eyeType, eyeType) || other.eyeType == eyeType)&&(identical(other.eyeSize, eyeSize) || other.eyeSize == eyeSize)&&(identical(other.eyeSpacing, eyeSpacing) || other.eyeSpacing == eyeSpacing)&&(identical(other.eyeTilt, eyeTilt) || other.eyeTilt == eyeTilt)&&(identical(other.noseType, noseType) || other.noseType == noseType)&&(identical(other.mouthType, mouthType) || other.mouthType == mouthType)&&(identical(other.cheekType, cheekType) || other.cheekType == cheekType)&&(identical(other.muzzleType, muzzleType) || other.muzzleType == muzzleType)&&(identical(other.muzzleSize, muzzleSize) || other.muzzleSize == muzzleSize));
}


@override
int get hashCode => Object.hash(runtimeType,eyeType,eyeSize,eyeSpacing,eyeTilt,noseType,mouthType,cheekType,muzzleType,muzzleSize);

@override
String toString() {
  return 'PetFaceDna(eyeType: $eyeType, eyeSize: $eyeSize, eyeSpacing: $eyeSpacing, eyeTilt: $eyeTilt, noseType: $noseType, mouthType: $mouthType, cheekType: $cheekType, muzzleType: $muzzleType, muzzleSize: $muzzleSize)';
}


}

/// @nodoc
abstract mixin class $PetFaceDnaCopyWith<$Res>  {
  factory $PetFaceDnaCopyWith(PetFaceDna value, $Res Function(PetFaceDna) _then) = _$PetFaceDnaCopyWithImpl;
@useResult
$Res call({
 EyeType eyeType, double eyeSize, double eyeSpacing, double eyeTilt, NoseType noseType, MouthType mouthType, CheekType cheekType, MuzzleType muzzleType, double muzzleSize
});




}
/// @nodoc
class _$PetFaceDnaCopyWithImpl<$Res>
    implements $PetFaceDnaCopyWith<$Res> {
  _$PetFaceDnaCopyWithImpl(this._self, this._then);

  final PetFaceDna _self;
  final $Res Function(PetFaceDna) _then;

/// Create a copy of PetFaceDna
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eyeType = null,Object? eyeSize = null,Object? eyeSpacing = null,Object? eyeTilt = null,Object? noseType = null,Object? mouthType = null,Object? cheekType = null,Object? muzzleType = null,Object? muzzleSize = null,}) {
  return _then(_self.copyWith(
eyeType: null == eyeType ? _self.eyeType : eyeType // ignore: cast_nullable_to_non_nullable
as EyeType,eyeSize: null == eyeSize ? _self.eyeSize : eyeSize // ignore: cast_nullable_to_non_nullable
as double,eyeSpacing: null == eyeSpacing ? _self.eyeSpacing : eyeSpacing // ignore: cast_nullable_to_non_nullable
as double,eyeTilt: null == eyeTilt ? _self.eyeTilt : eyeTilt // ignore: cast_nullable_to_non_nullable
as double,noseType: null == noseType ? _self.noseType : noseType // ignore: cast_nullable_to_non_nullable
as NoseType,mouthType: null == mouthType ? _self.mouthType : mouthType // ignore: cast_nullable_to_non_nullable
as MouthType,cheekType: null == cheekType ? _self.cheekType : cheekType // ignore: cast_nullable_to_non_nullable
as CheekType,muzzleType: null == muzzleType ? _self.muzzleType : muzzleType // ignore: cast_nullable_to_non_nullable
as MuzzleType,muzzleSize: null == muzzleSize ? _self.muzzleSize : muzzleSize // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PetFaceDna].
extension PetFaceDnaPatterns on PetFaceDna {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetFaceDna value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetFaceDna() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetFaceDna value)  $default,){
final _that = this;
switch (_that) {
case _PetFaceDna():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetFaceDna value)?  $default,){
final _that = this;
switch (_that) {
case _PetFaceDna() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EyeType eyeType,  double eyeSize,  double eyeSpacing,  double eyeTilt,  NoseType noseType,  MouthType mouthType,  CheekType cheekType,  MuzzleType muzzleType,  double muzzleSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetFaceDna() when $default != null:
return $default(_that.eyeType,_that.eyeSize,_that.eyeSpacing,_that.eyeTilt,_that.noseType,_that.mouthType,_that.cheekType,_that.muzzleType,_that.muzzleSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EyeType eyeType,  double eyeSize,  double eyeSpacing,  double eyeTilt,  NoseType noseType,  MouthType mouthType,  CheekType cheekType,  MuzzleType muzzleType,  double muzzleSize)  $default,) {final _that = this;
switch (_that) {
case _PetFaceDna():
return $default(_that.eyeType,_that.eyeSize,_that.eyeSpacing,_that.eyeTilt,_that.noseType,_that.mouthType,_that.cheekType,_that.muzzleType,_that.muzzleSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EyeType eyeType,  double eyeSize,  double eyeSpacing,  double eyeTilt,  NoseType noseType,  MouthType mouthType,  CheekType cheekType,  MuzzleType muzzleType,  double muzzleSize)?  $default,) {final _that = this;
switch (_that) {
case _PetFaceDna() when $default != null:
return $default(_that.eyeType,_that.eyeSize,_that.eyeSpacing,_that.eyeTilt,_that.noseType,_that.mouthType,_that.cheekType,_that.muzzleType,_that.muzzleSize);case _:
  return null;

}
}

}

/// @nodoc


class _PetFaceDna extends PetFaceDna {
  const _PetFaceDna({this.eyeType = EyeType.round, this.eyeSize = 1.0, this.eyeSpacing = 1.0, this.eyeTilt = 0.0, this.noseType = NoseType.dot, this.mouthType = MouthType.smile, this.cheekType = CheekType.blush, this.muzzleType = MuzzleType.oval, this.muzzleSize = 0.6}): super._();
  

@override@JsonKey() final  EyeType eyeType;
@override@JsonKey() final  double eyeSize;
/// 0.8..1.2 distance between eyes
@override@JsonKey() final  double eyeSpacing;
/// -1..1 eye tilt
@override@JsonKey() final  double eyeTilt;
@override@JsonKey() final  NoseType noseType;
@override@JsonKey() final  MouthType mouthType;
@override@JsonKey() final  CheekType cheekType;
@override@JsonKey() final  MuzzleType muzzleType;
/// 0..1 how big the "muzzle" (oval muzzle)
@override@JsonKey() final  double muzzleSize;

/// Create a copy of PetFaceDna
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetFaceDnaCopyWith<_PetFaceDna> get copyWith => __$PetFaceDnaCopyWithImpl<_PetFaceDna>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetFaceDna&&(identical(other.eyeType, eyeType) || other.eyeType == eyeType)&&(identical(other.eyeSize, eyeSize) || other.eyeSize == eyeSize)&&(identical(other.eyeSpacing, eyeSpacing) || other.eyeSpacing == eyeSpacing)&&(identical(other.eyeTilt, eyeTilt) || other.eyeTilt == eyeTilt)&&(identical(other.noseType, noseType) || other.noseType == noseType)&&(identical(other.mouthType, mouthType) || other.mouthType == mouthType)&&(identical(other.cheekType, cheekType) || other.cheekType == cheekType)&&(identical(other.muzzleType, muzzleType) || other.muzzleType == muzzleType)&&(identical(other.muzzleSize, muzzleSize) || other.muzzleSize == muzzleSize));
}


@override
int get hashCode => Object.hash(runtimeType,eyeType,eyeSize,eyeSpacing,eyeTilt,noseType,mouthType,cheekType,muzzleType,muzzleSize);

@override
String toString() {
  return 'PetFaceDna(eyeType: $eyeType, eyeSize: $eyeSize, eyeSpacing: $eyeSpacing, eyeTilt: $eyeTilt, noseType: $noseType, mouthType: $mouthType, cheekType: $cheekType, muzzleType: $muzzleType, muzzleSize: $muzzleSize)';
}


}

/// @nodoc
abstract mixin class _$PetFaceDnaCopyWith<$Res> implements $PetFaceDnaCopyWith<$Res> {
  factory _$PetFaceDnaCopyWith(_PetFaceDna value, $Res Function(_PetFaceDna) _then) = __$PetFaceDnaCopyWithImpl;
@override @useResult
$Res call({
 EyeType eyeType, double eyeSize, double eyeSpacing, double eyeTilt, NoseType noseType, MouthType mouthType, CheekType cheekType, MuzzleType muzzleType, double muzzleSize
});




}
/// @nodoc
class __$PetFaceDnaCopyWithImpl<$Res>
    implements _$PetFaceDnaCopyWith<$Res> {
  __$PetFaceDnaCopyWithImpl(this._self, this._then);

  final _PetFaceDna _self;
  final $Res Function(_PetFaceDna) _then;

/// Create a copy of PetFaceDna
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eyeType = null,Object? eyeSize = null,Object? eyeSpacing = null,Object? eyeTilt = null,Object? noseType = null,Object? mouthType = null,Object? cheekType = null,Object? muzzleType = null,Object? muzzleSize = null,}) {
  return _then(_PetFaceDna(
eyeType: null == eyeType ? _self.eyeType : eyeType // ignore: cast_nullable_to_non_nullable
as EyeType,eyeSize: null == eyeSize ? _self.eyeSize : eyeSize // ignore: cast_nullable_to_non_nullable
as double,eyeSpacing: null == eyeSpacing ? _self.eyeSpacing : eyeSpacing // ignore: cast_nullable_to_non_nullable
as double,eyeTilt: null == eyeTilt ? _self.eyeTilt : eyeTilt // ignore: cast_nullable_to_non_nullable
as double,noseType: null == noseType ? _self.noseType : noseType // ignore: cast_nullable_to_non_nullable
as NoseType,mouthType: null == mouthType ? _self.mouthType : mouthType // ignore: cast_nullable_to_non_nullable
as MouthType,cheekType: null == cheekType ? _self.cheekType : cheekType // ignore: cast_nullable_to_non_nullable
as CheekType,muzzleType: null == muzzleType ? _self.muzzleType : muzzleType // ignore: cast_nullable_to_non_nullable
as MuzzleType,muzzleSize: null == muzzleSize ? _self.muzzleSize : muzzleSize // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$PetDna {

/// Important for migrations: change generator — increase version.
 int get dnaVersion; PetMorphology get morphology; PetFaceDna get face; PetAppearance get appearance;
/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetDnaCopyWith<PetDna> get copyWith => _$PetDnaCopyWithImpl<PetDna>(this as PetDna, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetDna&&(identical(other.dnaVersion, dnaVersion) || other.dnaVersion == dnaVersion)&&(identical(other.morphology, morphology) || other.morphology == morphology)&&(identical(other.face, face) || other.face == face)&&(identical(other.appearance, appearance) || other.appearance == appearance));
}


@override
int get hashCode => Object.hash(runtimeType,dnaVersion,morphology,face,appearance);

@override
String toString() {
  return 'PetDna(dnaVersion: $dnaVersion, morphology: $morphology, face: $face, appearance: $appearance)';
}


}

/// @nodoc
abstract mixin class $PetDnaCopyWith<$Res>  {
  factory $PetDnaCopyWith(PetDna value, $Res Function(PetDna) _then) = _$PetDnaCopyWithImpl;
@useResult
$Res call({
 int dnaVersion, PetMorphology morphology, PetFaceDna face, PetAppearance appearance
});


$PetMorphologyCopyWith<$Res> get morphology;$PetFaceDnaCopyWith<$Res> get face;$PetAppearanceCopyWith<$Res> get appearance;

}
/// @nodoc
class _$PetDnaCopyWithImpl<$Res>
    implements $PetDnaCopyWith<$Res> {
  _$PetDnaCopyWithImpl(this._self, this._then);

  final PetDna _self;
  final $Res Function(PetDna) _then;

/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dnaVersion = null,Object? morphology = null,Object? face = null,Object? appearance = null,}) {
  return _then(_self.copyWith(
dnaVersion: null == dnaVersion ? _self.dnaVersion : dnaVersion // ignore: cast_nullable_to_non_nullable
as int,morphology: null == morphology ? _self.morphology : morphology // ignore: cast_nullable_to_non_nullable
as PetMorphology,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as PetFaceDna,appearance: null == appearance ? _self.appearance : appearance // ignore: cast_nullable_to_non_nullable
as PetAppearance,
  ));
}
/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetMorphologyCopyWith<$Res> get morphology {
  
  return $PetMorphologyCopyWith<$Res>(_self.morphology, (value) {
    return _then(_self.copyWith(morphology: value));
  });
}/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetFaceDnaCopyWith<$Res> get face {
  
  return $PetFaceDnaCopyWith<$Res>(_self.face, (value) {
    return _then(_self.copyWith(face: value));
  });
}/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetAppearanceCopyWith<$Res> get appearance {
  
  return $PetAppearanceCopyWith<$Res>(_self.appearance, (value) {
    return _then(_self.copyWith(appearance: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetDna].
extension PetDnaPatterns on PetDna {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetDna value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetDna() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetDna value)  $default,){
final _that = this;
switch (_that) {
case _PetDna():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetDna value)?  $default,){
final _that = this;
switch (_that) {
case _PetDna() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int dnaVersion,  PetMorphology morphology,  PetFaceDna face,  PetAppearance appearance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetDna() when $default != null:
return $default(_that.dnaVersion,_that.morphology,_that.face,_that.appearance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int dnaVersion,  PetMorphology morphology,  PetFaceDna face,  PetAppearance appearance)  $default,) {final _that = this;
switch (_that) {
case _PetDna():
return $default(_that.dnaVersion,_that.morphology,_that.face,_that.appearance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int dnaVersion,  PetMorphology morphology,  PetFaceDna face,  PetAppearance appearance)?  $default,) {final _that = this;
switch (_that) {
case _PetDna() when $default != null:
return $default(_that.dnaVersion,_that.morphology,_that.face,_that.appearance);case _:
  return null;

}
}

}

/// @nodoc


class _PetDna extends PetDna {
  const _PetDna({this.dnaVersion = 1, required this.morphology, required this.face, required this.appearance}): super._();
  

/// Important for migrations: change generator — increase version.
@override@JsonKey() final  int dnaVersion;
@override final  PetMorphology morphology;
@override final  PetFaceDna face;
@override final  PetAppearance appearance;

/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetDnaCopyWith<_PetDna> get copyWith => __$PetDnaCopyWithImpl<_PetDna>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetDna&&(identical(other.dnaVersion, dnaVersion) || other.dnaVersion == dnaVersion)&&(identical(other.morphology, morphology) || other.morphology == morphology)&&(identical(other.face, face) || other.face == face)&&(identical(other.appearance, appearance) || other.appearance == appearance));
}


@override
int get hashCode => Object.hash(runtimeType,dnaVersion,morphology,face,appearance);

@override
String toString() {
  return 'PetDna(dnaVersion: $dnaVersion, morphology: $morphology, face: $face, appearance: $appearance)';
}


}

/// @nodoc
abstract mixin class _$PetDnaCopyWith<$Res> implements $PetDnaCopyWith<$Res> {
  factory _$PetDnaCopyWith(_PetDna value, $Res Function(_PetDna) _then) = __$PetDnaCopyWithImpl;
@override @useResult
$Res call({
 int dnaVersion, PetMorphology morphology, PetFaceDna face, PetAppearance appearance
});


@override $PetMorphologyCopyWith<$Res> get morphology;@override $PetFaceDnaCopyWith<$Res> get face;@override $PetAppearanceCopyWith<$Res> get appearance;

}
/// @nodoc
class __$PetDnaCopyWithImpl<$Res>
    implements _$PetDnaCopyWith<$Res> {
  __$PetDnaCopyWithImpl(this._self, this._then);

  final _PetDna _self;
  final $Res Function(_PetDna) _then;

/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dnaVersion = null,Object? morphology = null,Object? face = null,Object? appearance = null,}) {
  return _then(_PetDna(
dnaVersion: null == dnaVersion ? _self.dnaVersion : dnaVersion // ignore: cast_nullable_to_non_nullable
as int,morphology: null == morphology ? _self.morphology : morphology // ignore: cast_nullable_to_non_nullable
as PetMorphology,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as PetFaceDna,appearance: null == appearance ? _self.appearance : appearance // ignore: cast_nullable_to_non_nullable
as PetAppearance,
  ));
}

/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetMorphologyCopyWith<$Res> get morphology {
  
  return $PetMorphologyCopyWith<$Res>(_self.morphology, (value) {
    return _then(_self.copyWith(morphology: value));
  });
}/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetFaceDnaCopyWith<$Res> get face {
  
  return $PetFaceDnaCopyWith<$Res>(_self.face, (value) {
    return _then(_self.copyWith(face: value));
  });
}/// Create a copy of PetDna
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetAppearanceCopyWith<$Res> get appearance {
  
  return $PetAppearanceCopyWith<$Res>(_self.appearance, (value) {
    return _then(_self.copyWith(appearance: value));
  });
}
}

// dart format on
