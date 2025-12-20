// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetStates {

 int get hunger; int get dirtiness; int get sleepiness;/// 0..100 (0 bad, 100 good)
 int get happiness; int get energy;/// Placeholders for future states (disease, stress, etc.)
 bool get isSick;
/// Create a copy of PetStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetStatesCopyWith<PetStates> get copyWith => _$PetStatesCopyWithImpl<PetStates>(this as PetStates, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetStates&&(identical(other.hunger, hunger) || other.hunger == hunger)&&(identical(other.dirtiness, dirtiness) || other.dirtiness == dirtiness)&&(identical(other.sleepiness, sleepiness) || other.sleepiness == sleepiness)&&(identical(other.happiness, happiness) || other.happiness == happiness)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.isSick, isSick) || other.isSick == isSick));
}


@override
int get hashCode => Object.hash(runtimeType,hunger,dirtiness,sleepiness,happiness,energy,isSick);

@override
String toString() {
  return 'PetStates(hunger: $hunger, dirtiness: $dirtiness, sleepiness: $sleepiness, happiness: $happiness, energy: $energy, isSick: $isSick)';
}


}

/// @nodoc
abstract mixin class $PetStatesCopyWith<$Res>  {
  factory $PetStatesCopyWith(PetStates value, $Res Function(PetStates) _then) = _$PetStatesCopyWithImpl;
@useResult
$Res call({
 int hunger, int dirtiness, int sleepiness, int happiness, int energy, bool isSick
});




}
/// @nodoc
class _$PetStatesCopyWithImpl<$Res>
    implements $PetStatesCopyWith<$Res> {
  _$PetStatesCopyWithImpl(this._self, this._then);

  final PetStates _self;
  final $Res Function(PetStates) _then;

/// Create a copy of PetStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hunger = null,Object? dirtiness = null,Object? sleepiness = null,Object? happiness = null,Object? energy = null,Object? isSick = null,}) {
  return _then(_self.copyWith(
hunger: null == hunger ? _self.hunger : hunger // ignore: cast_nullable_to_non_nullable
as int,dirtiness: null == dirtiness ? _self.dirtiness : dirtiness // ignore: cast_nullable_to_non_nullable
as int,sleepiness: null == sleepiness ? _self.sleepiness : sleepiness // ignore: cast_nullable_to_non_nullable
as int,happiness: null == happiness ? _self.happiness : happiness // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,isSick: null == isSick ? _self.isSick : isSick // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PetStates].
extension PetStatesPatterns on PetStates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetStates value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetStates() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetStates value)  $default,){
final _that = this;
switch (_that) {
case _PetStates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetStates value)?  $default,){
final _that = this;
switch (_that) {
case _PetStates() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int hunger,  int dirtiness,  int sleepiness,  int happiness,  int energy,  bool isSick)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetStates() when $default != null:
return $default(_that.hunger,_that.dirtiness,_that.sleepiness,_that.happiness,_that.energy,_that.isSick);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int hunger,  int dirtiness,  int sleepiness,  int happiness,  int energy,  bool isSick)  $default,) {final _that = this;
switch (_that) {
case _PetStates():
return $default(_that.hunger,_that.dirtiness,_that.sleepiness,_that.happiness,_that.energy,_that.isSick);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int hunger,  int dirtiness,  int sleepiness,  int happiness,  int energy,  bool isSick)?  $default,) {final _that = this;
switch (_that) {
case _PetStates() when $default != null:
return $default(_that.hunger,_that.dirtiness,_that.sleepiness,_that.happiness,_that.energy,_that.isSick);case _:
  return null;

}
}

}

/// @nodoc


class _PetStates extends PetStates {
  const _PetStates({this.hunger = 0, this.dirtiness = 0, this.sleepiness = 0, this.happiness = 80, this.energy = 80, this.isSick = false}): super._();
  

@override@JsonKey() final  int hunger;
@override@JsonKey() final  int dirtiness;
@override@JsonKey() final  int sleepiness;
/// 0..100 (0 bad, 100 good)
@override@JsonKey() final  int happiness;
@override@JsonKey() final  int energy;
/// Placeholders for future states (disease, stress, etc.)
@override@JsonKey() final  bool isSick;

/// Create a copy of PetStates
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetStatesCopyWith<_PetStates> get copyWith => __$PetStatesCopyWithImpl<_PetStates>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetStates&&(identical(other.hunger, hunger) || other.hunger == hunger)&&(identical(other.dirtiness, dirtiness) || other.dirtiness == dirtiness)&&(identical(other.sleepiness, sleepiness) || other.sleepiness == sleepiness)&&(identical(other.happiness, happiness) || other.happiness == happiness)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.isSick, isSick) || other.isSick == isSick));
}


@override
int get hashCode => Object.hash(runtimeType,hunger,dirtiness,sleepiness,happiness,energy,isSick);

@override
String toString() {
  return 'PetStates(hunger: $hunger, dirtiness: $dirtiness, sleepiness: $sleepiness, happiness: $happiness, energy: $energy, isSick: $isSick)';
}


}

/// @nodoc
abstract mixin class _$PetStatesCopyWith<$Res> implements $PetStatesCopyWith<$Res> {
  factory _$PetStatesCopyWith(_PetStates value, $Res Function(_PetStates) _then) = __$PetStatesCopyWithImpl;
@override @useResult
$Res call({
 int hunger, int dirtiness, int sleepiness, int happiness, int energy, bool isSick
});




}
/// @nodoc
class __$PetStatesCopyWithImpl<$Res>
    implements _$PetStatesCopyWith<$Res> {
  __$PetStatesCopyWithImpl(this._self, this._then);

  final _PetStates _self;
  final $Res Function(_PetStates) _then;

/// Create a copy of PetStates
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hunger = null,Object? dirtiness = null,Object? sleepiness = null,Object? happiness = null,Object? energy = null,Object? isSick = null,}) {
  return _then(_PetStates(
hunger: null == hunger ? _self.hunger : hunger // ignore: cast_nullable_to_non_nullable
as int,dirtiness: null == dirtiness ? _self.dirtiness : dirtiness // ignore: cast_nullable_to_non_nullable
as int,sleepiness: null == sleepiness ? _self.sleepiness : sleepiness // ignore: cast_nullable_to_non_nullable
as int,happiness: null == happiness ? _self.happiness : happiness // ignore: cast_nullable_to_non_nullable
as int,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as int,isSick: null == isSick ? _self.isSick : isSick // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
