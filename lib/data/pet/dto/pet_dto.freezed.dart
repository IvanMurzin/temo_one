// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PetDto {

 int get schemaVersion; String get id; int get seed; PetDnaDto get dna; DateTime get createdAt; DateTime get lastSeenAt; PetStatesDto get states; PetLifecycleDto get lifecycle; EquippedCosmeticsDto get cosmetics;
/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetDtoCopyWith<PetDto> get copyWith => _$PetDtoCopyWithImpl<PetDto>(this as PetDto, _$identity);

  /// Serializes this PetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.dna, dna) || other.dna == dna)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt)&&(identical(other.states, states) || other.states == states)&&(identical(other.lifecycle, lifecycle) || other.lifecycle == lifecycle)&&(identical(other.cosmetics, cosmetics) || other.cosmetics == cosmetics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,id,seed,dna,createdAt,lastSeenAt,states,lifecycle,cosmetics);

@override
String toString() {
  return 'PetDto(schemaVersion: $schemaVersion, id: $id, seed: $seed, dna: $dna, createdAt: $createdAt, lastSeenAt: $lastSeenAt, states: $states, lifecycle: $lifecycle, cosmetics: $cosmetics)';
}


}

/// @nodoc
abstract mixin class $PetDtoCopyWith<$Res>  {
  factory $PetDtoCopyWith(PetDto value, $Res Function(PetDto) _then) = _$PetDtoCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, String id, int seed, PetDnaDto dna, DateTime createdAt, DateTime lastSeenAt, PetStatesDto states, PetLifecycleDto lifecycle, EquippedCosmeticsDto cosmetics
});


$PetDnaDtoCopyWith<$Res> get dna;$PetStatesDtoCopyWith<$Res> get states;$PetLifecycleDtoCopyWith<$Res> get lifecycle;$EquippedCosmeticsDtoCopyWith<$Res> get cosmetics;

}
/// @nodoc
class _$PetDtoCopyWithImpl<$Res>
    implements $PetDtoCopyWith<$Res> {
  _$PetDtoCopyWithImpl(this._self, this._then);

  final PetDto _self;
  final $Res Function(PetDto) _then;

/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? id = null,Object? seed = null,Object? dna = null,Object? createdAt = null,Object? lastSeenAt = null,Object? states = null,Object? lifecycle = null,Object? cosmetics = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,dna: null == dna ? _self.dna : dna // ignore: cast_nullable_to_non_nullable
as PetDnaDto,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenAt: null == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as PetStatesDto,lifecycle: null == lifecycle ? _self.lifecycle : lifecycle // ignore: cast_nullable_to_non_nullable
as PetLifecycleDto,cosmetics: null == cosmetics ? _self.cosmetics : cosmetics // ignore: cast_nullable_to_non_nullable
as EquippedCosmeticsDto,
  ));
}
/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDnaDtoCopyWith<$Res> get dna {
  
  return $PetDnaDtoCopyWith<$Res>(_self.dna, (value) {
    return _then(_self.copyWith(dna: value));
  });
}/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetStatesDtoCopyWith<$Res> get states {
  
  return $PetStatesDtoCopyWith<$Res>(_self.states, (value) {
    return _then(_self.copyWith(states: value));
  });
}/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetLifecycleDtoCopyWith<$Res> get lifecycle {
  
  return $PetLifecycleDtoCopyWith<$Res>(_self.lifecycle, (value) {
    return _then(_self.copyWith(lifecycle: value));
  });
}/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquippedCosmeticsDtoCopyWith<$Res> get cosmetics {
  
  return $EquippedCosmeticsDtoCopyWith<$Res>(_self.cosmetics, (value) {
    return _then(_self.copyWith(cosmetics: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetDto].
extension PetDtoPatterns on PetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetDto value)  $default,){
final _that = this;
switch (_that) {
case _PetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  String id,  int seed,  PetDnaDto dna,  DateTime createdAt,  DateTime lastSeenAt,  PetStatesDto states,  PetLifecycleDto lifecycle,  EquippedCosmeticsDto cosmetics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetDto() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.seed,_that.dna,_that.createdAt,_that.lastSeenAt,_that.states,_that.lifecycle,_that.cosmetics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  String id,  int seed,  PetDnaDto dna,  DateTime createdAt,  DateTime lastSeenAt,  PetStatesDto states,  PetLifecycleDto lifecycle,  EquippedCosmeticsDto cosmetics)  $default,) {final _that = this;
switch (_that) {
case _PetDto():
return $default(_that.schemaVersion,_that.id,_that.seed,_that.dna,_that.createdAt,_that.lastSeenAt,_that.states,_that.lifecycle,_that.cosmetics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  String id,  int seed,  PetDnaDto dna,  DateTime createdAt,  DateTime lastSeenAt,  PetStatesDto states,  PetLifecycleDto lifecycle,  EquippedCosmeticsDto cosmetics)?  $default,) {final _that = this;
switch (_that) {
case _PetDto() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.seed,_that.dna,_that.createdAt,_that.lastSeenAt,_that.states,_that.lifecycle,_that.cosmetics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetDto implements PetDto {
  const _PetDto({required this.schemaVersion, required this.id, required this.seed, required this.dna, required this.createdAt, required this.lastSeenAt, required this.states, required this.lifecycle, required this.cosmetics});
  factory _PetDto.fromJson(Map<String, dynamic> json) => _$PetDtoFromJson(json);

@override final  int schemaVersion;
@override final  String id;
@override final  int seed;
@override final  PetDnaDto dna;
@override final  DateTime createdAt;
@override final  DateTime lastSeenAt;
@override final  PetStatesDto states;
@override final  PetLifecycleDto lifecycle;
@override final  EquippedCosmeticsDto cosmetics;

/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetDtoCopyWith<_PetDto> get copyWith => __$PetDtoCopyWithImpl<_PetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.dna, dna) || other.dna == dna)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt)&&(identical(other.states, states) || other.states == states)&&(identical(other.lifecycle, lifecycle) || other.lifecycle == lifecycle)&&(identical(other.cosmetics, cosmetics) || other.cosmetics == cosmetics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,id,seed,dna,createdAt,lastSeenAt,states,lifecycle,cosmetics);

@override
String toString() {
  return 'PetDto(schemaVersion: $schemaVersion, id: $id, seed: $seed, dna: $dna, createdAt: $createdAt, lastSeenAt: $lastSeenAt, states: $states, lifecycle: $lifecycle, cosmetics: $cosmetics)';
}


}

/// @nodoc
abstract mixin class _$PetDtoCopyWith<$Res> implements $PetDtoCopyWith<$Res> {
  factory _$PetDtoCopyWith(_PetDto value, $Res Function(_PetDto) _then) = __$PetDtoCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, String id, int seed, PetDnaDto dna, DateTime createdAt, DateTime lastSeenAt, PetStatesDto states, PetLifecycleDto lifecycle, EquippedCosmeticsDto cosmetics
});


@override $PetDnaDtoCopyWith<$Res> get dna;@override $PetStatesDtoCopyWith<$Res> get states;@override $PetLifecycleDtoCopyWith<$Res> get lifecycle;@override $EquippedCosmeticsDtoCopyWith<$Res> get cosmetics;

}
/// @nodoc
class __$PetDtoCopyWithImpl<$Res>
    implements _$PetDtoCopyWith<$Res> {
  __$PetDtoCopyWithImpl(this._self, this._then);

  final _PetDto _self;
  final $Res Function(_PetDto) _then;

/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? id = null,Object? seed = null,Object? dna = null,Object? createdAt = null,Object? lastSeenAt = null,Object? states = null,Object? lifecycle = null,Object? cosmetics = null,}) {
  return _then(_PetDto(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,dna: null == dna ? _self.dna : dna // ignore: cast_nullable_to_non_nullable
as PetDnaDto,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenAt: null == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as PetStatesDto,lifecycle: null == lifecycle ? _self.lifecycle : lifecycle // ignore: cast_nullable_to_non_nullable
as PetLifecycleDto,cosmetics: null == cosmetics ? _self.cosmetics : cosmetics // ignore: cast_nullable_to_non_nullable
as EquippedCosmeticsDto,
  ));
}

/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDnaDtoCopyWith<$Res> get dna {
  
  return $PetDnaDtoCopyWith<$Res>(_self.dna, (value) {
    return _then(_self.copyWith(dna: value));
  });
}/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetStatesDtoCopyWith<$Res> get states {
  
  return $PetStatesDtoCopyWith<$Res>(_self.states, (value) {
    return _then(_self.copyWith(states: value));
  });
}/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetLifecycleDtoCopyWith<$Res> get lifecycle {
  
  return $PetLifecycleDtoCopyWith<$Res>(_self.lifecycle, (value) {
    return _then(_self.copyWith(lifecycle: value));
  });
}/// Create a copy of PetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquippedCosmeticsDtoCopyWith<$Res> get cosmetics {
  
  return $EquippedCosmeticsDtoCopyWith<$Res>(_self.cosmetics, (value) {
    return _then(_self.copyWith(cosmetics: value));
  });
}
}


/// @nodoc
mixin _$PetStatesDto {

 int get hunger; int get dirtiness; int get sleepiness; int get happiness; int get energy; bool get isSick;
/// Create a copy of PetStatesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetStatesDtoCopyWith<PetStatesDto> get copyWith => _$PetStatesDtoCopyWithImpl<PetStatesDto>(this as PetStatesDto, _$identity);

  /// Serializes this PetStatesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetStatesDto&&(identical(other.hunger, hunger) || other.hunger == hunger)&&(identical(other.dirtiness, dirtiness) || other.dirtiness == dirtiness)&&(identical(other.sleepiness, sleepiness) || other.sleepiness == sleepiness)&&(identical(other.happiness, happiness) || other.happiness == happiness)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.isSick, isSick) || other.isSick == isSick));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hunger,dirtiness,sleepiness,happiness,energy,isSick);

@override
String toString() {
  return 'PetStatesDto(hunger: $hunger, dirtiness: $dirtiness, sleepiness: $sleepiness, happiness: $happiness, energy: $energy, isSick: $isSick)';
}


}

/// @nodoc
abstract mixin class $PetStatesDtoCopyWith<$Res>  {
  factory $PetStatesDtoCopyWith(PetStatesDto value, $Res Function(PetStatesDto) _then) = _$PetStatesDtoCopyWithImpl;
@useResult
$Res call({
 int hunger, int dirtiness, int sleepiness, int happiness, int energy, bool isSick
});




}
/// @nodoc
class _$PetStatesDtoCopyWithImpl<$Res>
    implements $PetStatesDtoCopyWith<$Res> {
  _$PetStatesDtoCopyWithImpl(this._self, this._then);

  final PetStatesDto _self;
  final $Res Function(PetStatesDto) _then;

/// Create a copy of PetStatesDto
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


/// Adds pattern-matching-related methods to [PetStatesDto].
extension PetStatesDtoPatterns on PetStatesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetStatesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetStatesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetStatesDto value)  $default,){
final _that = this;
switch (_that) {
case _PetStatesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetStatesDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetStatesDto() when $default != null:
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
case _PetStatesDto() when $default != null:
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
case _PetStatesDto():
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
case _PetStatesDto() when $default != null:
return $default(_that.hunger,_that.dirtiness,_that.sleepiness,_that.happiness,_that.energy,_that.isSick);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetStatesDto implements PetStatesDto {
  const _PetStatesDto({required this.hunger, required this.dirtiness, required this.sleepiness, required this.happiness, required this.energy, required this.isSick});
  factory _PetStatesDto.fromJson(Map<String, dynamic> json) => _$PetStatesDtoFromJson(json);

@override final  int hunger;
@override final  int dirtiness;
@override final  int sleepiness;
@override final  int happiness;
@override final  int energy;
@override final  bool isSick;

/// Create a copy of PetStatesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetStatesDtoCopyWith<_PetStatesDto> get copyWith => __$PetStatesDtoCopyWithImpl<_PetStatesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetStatesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetStatesDto&&(identical(other.hunger, hunger) || other.hunger == hunger)&&(identical(other.dirtiness, dirtiness) || other.dirtiness == dirtiness)&&(identical(other.sleepiness, sleepiness) || other.sleepiness == sleepiness)&&(identical(other.happiness, happiness) || other.happiness == happiness)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.isSick, isSick) || other.isSick == isSick));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hunger,dirtiness,sleepiness,happiness,energy,isSick);

@override
String toString() {
  return 'PetStatesDto(hunger: $hunger, dirtiness: $dirtiness, sleepiness: $sleepiness, happiness: $happiness, energy: $energy, isSick: $isSick)';
}


}

/// @nodoc
abstract mixin class _$PetStatesDtoCopyWith<$Res> implements $PetStatesDtoCopyWith<$Res> {
  factory _$PetStatesDtoCopyWith(_PetStatesDto value, $Res Function(_PetStatesDto) _then) = __$PetStatesDtoCopyWithImpl;
@override @useResult
$Res call({
 int hunger, int dirtiness, int sleepiness, int happiness, int energy, bool isSick
});




}
/// @nodoc
class __$PetStatesDtoCopyWithImpl<$Res>
    implements _$PetStatesDtoCopyWith<$Res> {
  __$PetStatesDtoCopyWithImpl(this._self, this._then);

  final _PetStatesDto _self;
  final $Res Function(_PetStatesDto) _then;

/// Create a copy of PetStatesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hunger = null,Object? dirtiness = null,Object? sleepiness = null,Object? happiness = null,Object? energy = null,Object? isSick = null,}) {
  return _then(_PetStatesDto(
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


/// @nodoc
mixin _$PetLifecycleDto {

 String get status;// PetLifecycleStatus.name
 DateTime? get awaySince; int get returnsCount;
/// Create a copy of PetLifecycleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetLifecycleDtoCopyWith<PetLifecycleDto> get copyWith => _$PetLifecycleDtoCopyWithImpl<PetLifecycleDto>(this as PetLifecycleDto, _$identity);

  /// Serializes this PetLifecycleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetLifecycleDto&&(identical(other.status, status) || other.status == status)&&(identical(other.awaySince, awaySince) || other.awaySince == awaySince)&&(identical(other.returnsCount, returnsCount) || other.returnsCount == returnsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,awaySince,returnsCount);

@override
String toString() {
  return 'PetLifecycleDto(status: $status, awaySince: $awaySince, returnsCount: $returnsCount)';
}


}

/// @nodoc
abstract mixin class $PetLifecycleDtoCopyWith<$Res>  {
  factory $PetLifecycleDtoCopyWith(PetLifecycleDto value, $Res Function(PetLifecycleDto) _then) = _$PetLifecycleDtoCopyWithImpl;
@useResult
$Res call({
 String status, DateTime? awaySince, int returnsCount
});




}
/// @nodoc
class _$PetLifecycleDtoCopyWithImpl<$Res>
    implements $PetLifecycleDtoCopyWith<$Res> {
  _$PetLifecycleDtoCopyWithImpl(this._self, this._then);

  final PetLifecycleDto _self;
  final $Res Function(PetLifecycleDto) _then;

/// Create a copy of PetLifecycleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? awaySince = freezed,Object? returnsCount = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,awaySince: freezed == awaySince ? _self.awaySince : awaySince // ignore: cast_nullable_to_non_nullable
as DateTime?,returnsCount: null == returnsCount ? _self.returnsCount : returnsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetLifecycleDto].
extension PetLifecycleDtoPatterns on PetLifecycleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetLifecycleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetLifecycleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetLifecycleDto value)  $default,){
final _that = this;
switch (_that) {
case _PetLifecycleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetLifecycleDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetLifecycleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  DateTime? awaySince,  int returnsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetLifecycleDto() when $default != null:
return $default(_that.status,_that.awaySince,_that.returnsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  DateTime? awaySince,  int returnsCount)  $default,) {final _that = this;
switch (_that) {
case _PetLifecycleDto():
return $default(_that.status,_that.awaySince,_that.returnsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  DateTime? awaySince,  int returnsCount)?  $default,) {final _that = this;
switch (_that) {
case _PetLifecycleDto() when $default != null:
return $default(_that.status,_that.awaySince,_that.returnsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetLifecycleDto implements PetLifecycleDto {
  const _PetLifecycleDto({required this.status, this.awaySince, required this.returnsCount});
  factory _PetLifecycleDto.fromJson(Map<String, dynamic> json) => _$PetLifecycleDtoFromJson(json);

@override final  String status;
// PetLifecycleStatus.name
@override final  DateTime? awaySince;
@override final  int returnsCount;

/// Create a copy of PetLifecycleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetLifecycleDtoCopyWith<_PetLifecycleDto> get copyWith => __$PetLifecycleDtoCopyWithImpl<_PetLifecycleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetLifecycleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetLifecycleDto&&(identical(other.status, status) || other.status == status)&&(identical(other.awaySince, awaySince) || other.awaySince == awaySince)&&(identical(other.returnsCount, returnsCount) || other.returnsCount == returnsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,awaySince,returnsCount);

@override
String toString() {
  return 'PetLifecycleDto(status: $status, awaySince: $awaySince, returnsCount: $returnsCount)';
}


}

/// @nodoc
abstract mixin class _$PetLifecycleDtoCopyWith<$Res> implements $PetLifecycleDtoCopyWith<$Res> {
  factory _$PetLifecycleDtoCopyWith(_PetLifecycleDto value, $Res Function(_PetLifecycleDto) _then) = __$PetLifecycleDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, DateTime? awaySince, int returnsCount
});




}
/// @nodoc
class __$PetLifecycleDtoCopyWithImpl<$Res>
    implements _$PetLifecycleDtoCopyWith<$Res> {
  __$PetLifecycleDtoCopyWithImpl(this._self, this._then);

  final _PetLifecycleDto _self;
  final $Res Function(_PetLifecycleDto) _then;

/// Create a copy of PetLifecycleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? awaySince = freezed,Object? returnsCount = null,}) {
  return _then(_PetLifecycleDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,awaySince: freezed == awaySince ? _self.awaySince : awaySince // ignore: cast_nullable_to_non_nullable
as DateTime?,returnsCount: null == returnsCount ? _self.returnsCount : returnsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EquippedCosmeticsDto {

 String? get head; String? get face; String? get back; String? get paws; String? get hand;
/// Create a copy of EquippedCosmeticsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquippedCosmeticsDtoCopyWith<EquippedCosmeticsDto> get copyWith => _$EquippedCosmeticsDtoCopyWithImpl<EquippedCosmeticsDto>(this as EquippedCosmeticsDto, _$identity);

  /// Serializes this EquippedCosmeticsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquippedCosmeticsDto&&(identical(other.head, head) || other.head == head)&&(identical(other.face, face) || other.face == face)&&(identical(other.back, back) || other.back == back)&&(identical(other.paws, paws) || other.paws == paws)&&(identical(other.hand, hand) || other.hand == hand));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,head,face,back,paws,hand);

@override
String toString() {
  return 'EquippedCosmeticsDto(head: $head, face: $face, back: $back, paws: $paws, hand: $hand)';
}


}

/// @nodoc
abstract mixin class $EquippedCosmeticsDtoCopyWith<$Res>  {
  factory $EquippedCosmeticsDtoCopyWith(EquippedCosmeticsDto value, $Res Function(EquippedCosmeticsDto) _then) = _$EquippedCosmeticsDtoCopyWithImpl;
@useResult
$Res call({
 String? head, String? face, String? back, String? paws, String? hand
});




}
/// @nodoc
class _$EquippedCosmeticsDtoCopyWithImpl<$Res>
    implements $EquippedCosmeticsDtoCopyWith<$Res> {
  _$EquippedCosmeticsDtoCopyWithImpl(this._self, this._then);

  final EquippedCosmeticsDto _self;
  final $Res Function(EquippedCosmeticsDto) _then;

/// Create a copy of EquippedCosmeticsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? head = freezed,Object? face = freezed,Object? back = freezed,Object? paws = freezed,Object? hand = freezed,}) {
  return _then(_self.copyWith(
head: freezed == head ? _self.head : head // ignore: cast_nullable_to_non_nullable
as String?,face: freezed == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String?,back: freezed == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as String?,paws: freezed == paws ? _self.paws : paws // ignore: cast_nullable_to_non_nullable
as String?,hand: freezed == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EquippedCosmeticsDto].
extension EquippedCosmeticsDtoPatterns on EquippedCosmeticsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquippedCosmeticsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquippedCosmeticsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquippedCosmeticsDto value)  $default,){
final _that = this;
switch (_that) {
case _EquippedCosmeticsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquippedCosmeticsDto value)?  $default,){
final _that = this;
switch (_that) {
case _EquippedCosmeticsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? head,  String? face,  String? back,  String? paws,  String? hand)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquippedCosmeticsDto() when $default != null:
return $default(_that.head,_that.face,_that.back,_that.paws,_that.hand);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? head,  String? face,  String? back,  String? paws,  String? hand)  $default,) {final _that = this;
switch (_that) {
case _EquippedCosmeticsDto():
return $default(_that.head,_that.face,_that.back,_that.paws,_that.hand);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? head,  String? face,  String? back,  String? paws,  String? hand)?  $default,) {final _that = this;
switch (_that) {
case _EquippedCosmeticsDto() when $default != null:
return $default(_that.head,_that.face,_that.back,_that.paws,_that.hand);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquippedCosmeticsDto implements EquippedCosmeticsDto {
  const _EquippedCosmeticsDto({this.head, this.face, this.back, this.paws, this.hand});
  factory _EquippedCosmeticsDto.fromJson(Map<String, dynamic> json) => _$EquippedCosmeticsDtoFromJson(json);

@override final  String? head;
@override final  String? face;
@override final  String? back;
@override final  String? paws;
@override final  String? hand;

/// Create a copy of EquippedCosmeticsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquippedCosmeticsDtoCopyWith<_EquippedCosmeticsDto> get copyWith => __$EquippedCosmeticsDtoCopyWithImpl<_EquippedCosmeticsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquippedCosmeticsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquippedCosmeticsDto&&(identical(other.head, head) || other.head == head)&&(identical(other.face, face) || other.face == face)&&(identical(other.back, back) || other.back == back)&&(identical(other.paws, paws) || other.paws == paws)&&(identical(other.hand, hand) || other.hand == hand));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,head,face,back,paws,hand);

@override
String toString() {
  return 'EquippedCosmeticsDto(head: $head, face: $face, back: $back, paws: $paws, hand: $hand)';
}


}

/// @nodoc
abstract mixin class _$EquippedCosmeticsDtoCopyWith<$Res> implements $EquippedCosmeticsDtoCopyWith<$Res> {
  factory _$EquippedCosmeticsDtoCopyWith(_EquippedCosmeticsDto value, $Res Function(_EquippedCosmeticsDto) _then) = __$EquippedCosmeticsDtoCopyWithImpl;
@override @useResult
$Res call({
 String? head, String? face, String? back, String? paws, String? hand
});




}
/// @nodoc
class __$EquippedCosmeticsDtoCopyWithImpl<$Res>
    implements _$EquippedCosmeticsDtoCopyWith<$Res> {
  __$EquippedCosmeticsDtoCopyWithImpl(this._self, this._then);

  final _EquippedCosmeticsDto _self;
  final $Res Function(_EquippedCosmeticsDto) _then;

/// Create a copy of EquippedCosmeticsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? head = freezed,Object? face = freezed,Object? back = freezed,Object? paws = freezed,Object? hand = freezed,}) {
  return _then(_EquippedCosmeticsDto(
head: freezed == head ? _self.head : head // ignore: cast_nullable_to_non_nullable
as String?,face: freezed == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as String?,back: freezed == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as String?,paws: freezed == paws ? _self.paws : paws // ignore: cast_nullable_to_non_nullable
as String?,hand: freezed == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PetDnaDto {

 int get dnaVersion; PetColorPaletteDto get palette; PetMorphologyDto get morphology; PetFaceDnaDto get face; PetPatternDnaDto get pattern; PetRenderStyleDto get style;
/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetDnaDtoCopyWith<PetDnaDto> get copyWith => _$PetDnaDtoCopyWithImpl<PetDnaDto>(this as PetDnaDto, _$identity);

  /// Serializes this PetDnaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetDnaDto&&(identical(other.dnaVersion, dnaVersion) || other.dnaVersion == dnaVersion)&&(identical(other.palette, palette) || other.palette == palette)&&(identical(other.morphology, morphology) || other.morphology == morphology)&&(identical(other.face, face) || other.face == face)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.style, style) || other.style == style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dnaVersion,palette,morphology,face,pattern,style);

@override
String toString() {
  return 'PetDnaDto(dnaVersion: $dnaVersion, palette: $palette, morphology: $morphology, face: $face, pattern: $pattern, style: $style)';
}


}

/// @nodoc
abstract mixin class $PetDnaDtoCopyWith<$Res>  {
  factory $PetDnaDtoCopyWith(PetDnaDto value, $Res Function(PetDnaDto) _then) = _$PetDnaDtoCopyWithImpl;
@useResult
$Res call({
 int dnaVersion, PetColorPaletteDto palette, PetMorphologyDto morphology, PetFaceDnaDto face, PetPatternDnaDto pattern, PetRenderStyleDto style
});


$PetColorPaletteDtoCopyWith<$Res> get palette;$PetMorphologyDtoCopyWith<$Res> get morphology;$PetFaceDnaDtoCopyWith<$Res> get face;$PetPatternDnaDtoCopyWith<$Res> get pattern;$PetRenderStyleDtoCopyWith<$Res> get style;

}
/// @nodoc
class _$PetDnaDtoCopyWithImpl<$Res>
    implements $PetDnaDtoCopyWith<$Res> {
  _$PetDnaDtoCopyWithImpl(this._self, this._then);

  final PetDnaDto _self;
  final $Res Function(PetDnaDto) _then;

/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dnaVersion = null,Object? palette = null,Object? morphology = null,Object? face = null,Object? pattern = null,Object? style = null,}) {
  return _then(_self.copyWith(
dnaVersion: null == dnaVersion ? _self.dnaVersion : dnaVersion // ignore: cast_nullable_to_non_nullable
as int,palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as PetColorPaletteDto,morphology: null == morphology ? _self.morphology : morphology // ignore: cast_nullable_to_non_nullable
as PetMorphologyDto,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as PetFaceDnaDto,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as PetPatternDnaDto,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as PetRenderStyleDto,
  ));
}
/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetColorPaletteDtoCopyWith<$Res> get palette {
  
  return $PetColorPaletteDtoCopyWith<$Res>(_self.palette, (value) {
    return _then(_self.copyWith(palette: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetMorphologyDtoCopyWith<$Res> get morphology {
  
  return $PetMorphologyDtoCopyWith<$Res>(_self.morphology, (value) {
    return _then(_self.copyWith(morphology: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetFaceDnaDtoCopyWith<$Res> get face {
  
  return $PetFaceDnaDtoCopyWith<$Res>(_self.face, (value) {
    return _then(_self.copyWith(face: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetPatternDnaDtoCopyWith<$Res> get pattern {
  
  return $PetPatternDnaDtoCopyWith<$Res>(_self.pattern, (value) {
    return _then(_self.copyWith(pattern: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetRenderStyleDtoCopyWith<$Res> get style {
  
  return $PetRenderStyleDtoCopyWith<$Res>(_self.style, (value) {
    return _then(_self.copyWith(style: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetDnaDto].
extension PetDnaDtoPatterns on PetDnaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetDnaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetDnaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetDnaDto value)  $default,){
final _that = this;
switch (_that) {
case _PetDnaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetDnaDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetDnaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int dnaVersion,  PetColorPaletteDto palette,  PetMorphologyDto morphology,  PetFaceDnaDto face,  PetPatternDnaDto pattern,  PetRenderStyleDto style)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetDnaDto() when $default != null:
return $default(_that.dnaVersion,_that.palette,_that.morphology,_that.face,_that.pattern,_that.style);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int dnaVersion,  PetColorPaletteDto palette,  PetMorphologyDto morphology,  PetFaceDnaDto face,  PetPatternDnaDto pattern,  PetRenderStyleDto style)  $default,) {final _that = this;
switch (_that) {
case _PetDnaDto():
return $default(_that.dnaVersion,_that.palette,_that.morphology,_that.face,_that.pattern,_that.style);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int dnaVersion,  PetColorPaletteDto palette,  PetMorphologyDto morphology,  PetFaceDnaDto face,  PetPatternDnaDto pattern,  PetRenderStyleDto style)?  $default,) {final _that = this;
switch (_that) {
case _PetDnaDto() when $default != null:
return $default(_that.dnaVersion,_that.palette,_that.morphology,_that.face,_that.pattern,_that.style);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetDnaDto implements PetDnaDto {
  const _PetDnaDto({required this.dnaVersion, required this.palette, required this.morphology, required this.face, required this.pattern, required this.style});
  factory _PetDnaDto.fromJson(Map<String, dynamic> json) => _$PetDnaDtoFromJson(json);

@override final  int dnaVersion;
@override final  PetColorPaletteDto palette;
@override final  PetMorphologyDto morphology;
@override final  PetFaceDnaDto face;
@override final  PetPatternDnaDto pattern;
@override final  PetRenderStyleDto style;

/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetDnaDtoCopyWith<_PetDnaDto> get copyWith => __$PetDnaDtoCopyWithImpl<_PetDnaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetDnaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetDnaDto&&(identical(other.dnaVersion, dnaVersion) || other.dnaVersion == dnaVersion)&&(identical(other.palette, palette) || other.palette == palette)&&(identical(other.morphology, morphology) || other.morphology == morphology)&&(identical(other.face, face) || other.face == face)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.style, style) || other.style == style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dnaVersion,palette,morphology,face,pattern,style);

@override
String toString() {
  return 'PetDnaDto(dnaVersion: $dnaVersion, palette: $palette, morphology: $morphology, face: $face, pattern: $pattern, style: $style)';
}


}

/// @nodoc
abstract mixin class _$PetDnaDtoCopyWith<$Res> implements $PetDnaDtoCopyWith<$Res> {
  factory _$PetDnaDtoCopyWith(_PetDnaDto value, $Res Function(_PetDnaDto) _then) = __$PetDnaDtoCopyWithImpl;
@override @useResult
$Res call({
 int dnaVersion, PetColorPaletteDto palette, PetMorphologyDto morphology, PetFaceDnaDto face, PetPatternDnaDto pattern, PetRenderStyleDto style
});


@override $PetColorPaletteDtoCopyWith<$Res> get palette;@override $PetMorphologyDtoCopyWith<$Res> get morphology;@override $PetFaceDnaDtoCopyWith<$Res> get face;@override $PetPatternDnaDtoCopyWith<$Res> get pattern;@override $PetRenderStyleDtoCopyWith<$Res> get style;

}
/// @nodoc
class __$PetDnaDtoCopyWithImpl<$Res>
    implements _$PetDnaDtoCopyWith<$Res> {
  __$PetDnaDtoCopyWithImpl(this._self, this._then);

  final _PetDnaDto _self;
  final $Res Function(_PetDnaDto) _then;

/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dnaVersion = null,Object? palette = null,Object? morphology = null,Object? face = null,Object? pattern = null,Object? style = null,}) {
  return _then(_PetDnaDto(
dnaVersion: null == dnaVersion ? _self.dnaVersion : dnaVersion // ignore: cast_nullable_to_non_nullable
as int,palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as PetColorPaletteDto,morphology: null == morphology ? _self.morphology : morphology // ignore: cast_nullable_to_non_nullable
as PetMorphologyDto,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as PetFaceDnaDto,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as PetPatternDnaDto,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as PetRenderStyleDto,
  ));
}

/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetColorPaletteDtoCopyWith<$Res> get palette {
  
  return $PetColorPaletteDtoCopyWith<$Res>(_self.palette, (value) {
    return _then(_self.copyWith(palette: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetMorphologyDtoCopyWith<$Res> get morphology {
  
  return $PetMorphologyDtoCopyWith<$Res>(_self.morphology, (value) {
    return _then(_self.copyWith(morphology: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetFaceDnaDtoCopyWith<$Res> get face {
  
  return $PetFaceDnaDtoCopyWith<$Res>(_self.face, (value) {
    return _then(_self.copyWith(face: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetPatternDnaDtoCopyWith<$Res> get pattern {
  
  return $PetPatternDnaDtoCopyWith<$Res>(_self.pattern, (value) {
    return _then(_self.copyWith(pattern: value));
  });
}/// Create a copy of PetDnaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetRenderStyleDtoCopyWith<$Res> get style {
  
  return $PetRenderStyleDtoCopyWith<$Res>(_self.style, (value) {
    return _then(_self.copyWith(style: value));
  });
}
}


/// @nodoc
mixin _$PetColorPaletteDto {

 int get base; int get secondary; int get accent; int get belly; int get muzzle; int get blush; int get eyeSclera; int get pupil; int get pattern;
/// Create a copy of PetColorPaletteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetColorPaletteDtoCopyWith<PetColorPaletteDto> get copyWith => _$PetColorPaletteDtoCopyWithImpl<PetColorPaletteDto>(this as PetColorPaletteDto, _$identity);

  /// Serializes this PetColorPaletteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetColorPaletteDto&&(identical(other.base, base) || other.base == base)&&(identical(other.secondary, secondary) || other.secondary == secondary)&&(identical(other.accent, accent) || other.accent == accent)&&(identical(other.belly, belly) || other.belly == belly)&&(identical(other.muzzle, muzzle) || other.muzzle == muzzle)&&(identical(other.blush, blush) || other.blush == blush)&&(identical(other.eyeSclera, eyeSclera) || other.eyeSclera == eyeSclera)&&(identical(other.pupil, pupil) || other.pupil == pupil)&&(identical(other.pattern, pattern) || other.pattern == pattern));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,base,secondary,accent,belly,muzzle,blush,eyeSclera,pupil,pattern);

@override
String toString() {
  return 'PetColorPaletteDto(base: $base, secondary: $secondary, accent: $accent, belly: $belly, muzzle: $muzzle, blush: $blush, eyeSclera: $eyeSclera, pupil: $pupil, pattern: $pattern)';
}


}

/// @nodoc
abstract mixin class $PetColorPaletteDtoCopyWith<$Res>  {
  factory $PetColorPaletteDtoCopyWith(PetColorPaletteDto value, $Res Function(PetColorPaletteDto) _then) = _$PetColorPaletteDtoCopyWithImpl;
@useResult
$Res call({
 int base, int secondary, int accent, int belly, int muzzle, int blush, int eyeSclera, int pupil, int pattern
});




}
/// @nodoc
class _$PetColorPaletteDtoCopyWithImpl<$Res>
    implements $PetColorPaletteDtoCopyWith<$Res> {
  _$PetColorPaletteDtoCopyWithImpl(this._self, this._then);

  final PetColorPaletteDto _self;
  final $Res Function(PetColorPaletteDto) _then;

/// Create a copy of PetColorPaletteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = null,Object? secondary = null,Object? accent = null,Object? belly = null,Object? muzzle = null,Object? blush = null,Object? eyeSclera = null,Object? pupil = null,Object? pattern = null,}) {
  return _then(_self.copyWith(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as int,secondary: null == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as int,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as int,belly: null == belly ? _self.belly : belly // ignore: cast_nullable_to_non_nullable
as int,muzzle: null == muzzle ? _self.muzzle : muzzle // ignore: cast_nullable_to_non_nullable
as int,blush: null == blush ? _self.blush : blush // ignore: cast_nullable_to_non_nullable
as int,eyeSclera: null == eyeSclera ? _self.eyeSclera : eyeSclera // ignore: cast_nullable_to_non_nullable
as int,pupil: null == pupil ? _self.pupil : pupil // ignore: cast_nullable_to_non_nullable
as int,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetColorPaletteDto].
extension PetColorPaletteDtoPatterns on PetColorPaletteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetColorPaletteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetColorPaletteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetColorPaletteDto value)  $default,){
final _that = this;
switch (_that) {
case _PetColorPaletteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetColorPaletteDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetColorPaletteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int base,  int secondary,  int accent,  int belly,  int muzzle,  int blush,  int eyeSclera,  int pupil,  int pattern)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetColorPaletteDto() when $default != null:
return $default(_that.base,_that.secondary,_that.accent,_that.belly,_that.muzzle,_that.blush,_that.eyeSclera,_that.pupil,_that.pattern);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int base,  int secondary,  int accent,  int belly,  int muzzle,  int blush,  int eyeSclera,  int pupil,  int pattern)  $default,) {final _that = this;
switch (_that) {
case _PetColorPaletteDto():
return $default(_that.base,_that.secondary,_that.accent,_that.belly,_that.muzzle,_that.blush,_that.eyeSclera,_that.pupil,_that.pattern);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int base,  int secondary,  int accent,  int belly,  int muzzle,  int blush,  int eyeSclera,  int pupil,  int pattern)?  $default,) {final _that = this;
switch (_that) {
case _PetColorPaletteDto() when $default != null:
return $default(_that.base,_that.secondary,_that.accent,_that.belly,_that.muzzle,_that.blush,_that.eyeSclera,_that.pupil,_that.pattern);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetColorPaletteDto implements PetColorPaletteDto {
  const _PetColorPaletteDto({required this.base, required this.secondary, required this.accent, required this.belly, required this.muzzle, required this.blush, required this.eyeSclera, required this.pupil, required this.pattern});
  factory _PetColorPaletteDto.fromJson(Map<String, dynamic> json) => _$PetColorPaletteDtoFromJson(json);

@override final  int base;
@override final  int secondary;
@override final  int accent;
@override final  int belly;
@override final  int muzzle;
@override final  int blush;
@override final  int eyeSclera;
@override final  int pupil;
@override final  int pattern;

/// Create a copy of PetColorPaletteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetColorPaletteDtoCopyWith<_PetColorPaletteDto> get copyWith => __$PetColorPaletteDtoCopyWithImpl<_PetColorPaletteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetColorPaletteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetColorPaletteDto&&(identical(other.base, base) || other.base == base)&&(identical(other.secondary, secondary) || other.secondary == secondary)&&(identical(other.accent, accent) || other.accent == accent)&&(identical(other.belly, belly) || other.belly == belly)&&(identical(other.muzzle, muzzle) || other.muzzle == muzzle)&&(identical(other.blush, blush) || other.blush == blush)&&(identical(other.eyeSclera, eyeSclera) || other.eyeSclera == eyeSclera)&&(identical(other.pupil, pupil) || other.pupil == pupil)&&(identical(other.pattern, pattern) || other.pattern == pattern));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,base,secondary,accent,belly,muzzle,blush,eyeSclera,pupil,pattern);

@override
String toString() {
  return 'PetColorPaletteDto(base: $base, secondary: $secondary, accent: $accent, belly: $belly, muzzle: $muzzle, blush: $blush, eyeSclera: $eyeSclera, pupil: $pupil, pattern: $pattern)';
}


}

/// @nodoc
abstract mixin class _$PetColorPaletteDtoCopyWith<$Res> implements $PetColorPaletteDtoCopyWith<$Res> {
  factory _$PetColorPaletteDtoCopyWith(_PetColorPaletteDto value, $Res Function(_PetColorPaletteDto) _then) = __$PetColorPaletteDtoCopyWithImpl;
@override @useResult
$Res call({
 int base, int secondary, int accent, int belly, int muzzle, int blush, int eyeSclera, int pupil, int pattern
});




}
/// @nodoc
class __$PetColorPaletteDtoCopyWithImpl<$Res>
    implements _$PetColorPaletteDtoCopyWith<$Res> {
  __$PetColorPaletteDtoCopyWithImpl(this._self, this._then);

  final _PetColorPaletteDto _self;
  final $Res Function(_PetColorPaletteDto) _then;

/// Create a copy of PetColorPaletteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = null,Object? secondary = null,Object? accent = null,Object? belly = null,Object? muzzle = null,Object? blush = null,Object? eyeSclera = null,Object? pupil = null,Object? pattern = null,}) {
  return _then(_PetColorPaletteDto(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as int,secondary: null == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as int,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as int,belly: null == belly ? _self.belly : belly // ignore: cast_nullable_to_non_nullable
as int,muzzle: null == muzzle ? _self.muzzle : muzzle // ignore: cast_nullable_to_non_nullable
as int,blush: null == blush ? _self.blush : blush // ignore: cast_nullable_to_non_nullable
as int,eyeSclera: null == eyeSclera ? _self.eyeSclera : eyeSclera // ignore: cast_nullable_to_non_nullable
as int,pupil: null == pupil ? _self.pupil : pupil // ignore: cast_nullable_to_non_nullable
as int,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PetRenderStyleDto {

 double get outlineStrength; double get shadowStrength; double get highlightStrength; double get blushStrength; int get detailLevel;
/// Create a copy of PetRenderStyleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetRenderStyleDtoCopyWith<PetRenderStyleDto> get copyWith => _$PetRenderStyleDtoCopyWithImpl<PetRenderStyleDto>(this as PetRenderStyleDto, _$identity);

  /// Serializes this PetRenderStyleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetRenderStyleDto&&(identical(other.outlineStrength, outlineStrength) || other.outlineStrength == outlineStrength)&&(identical(other.shadowStrength, shadowStrength) || other.shadowStrength == shadowStrength)&&(identical(other.highlightStrength, highlightStrength) || other.highlightStrength == highlightStrength)&&(identical(other.blushStrength, blushStrength) || other.blushStrength == blushStrength)&&(identical(other.detailLevel, detailLevel) || other.detailLevel == detailLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,outlineStrength,shadowStrength,highlightStrength,blushStrength,detailLevel);

@override
String toString() {
  return 'PetRenderStyleDto(outlineStrength: $outlineStrength, shadowStrength: $shadowStrength, highlightStrength: $highlightStrength, blushStrength: $blushStrength, detailLevel: $detailLevel)';
}


}

/// @nodoc
abstract mixin class $PetRenderStyleDtoCopyWith<$Res>  {
  factory $PetRenderStyleDtoCopyWith(PetRenderStyleDto value, $Res Function(PetRenderStyleDto) _then) = _$PetRenderStyleDtoCopyWithImpl;
@useResult
$Res call({
 double outlineStrength, double shadowStrength, double highlightStrength, double blushStrength, int detailLevel
});




}
/// @nodoc
class _$PetRenderStyleDtoCopyWithImpl<$Res>
    implements $PetRenderStyleDtoCopyWith<$Res> {
  _$PetRenderStyleDtoCopyWithImpl(this._self, this._then);

  final PetRenderStyleDto _self;
  final $Res Function(PetRenderStyleDto) _then;

/// Create a copy of PetRenderStyleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outlineStrength = null,Object? shadowStrength = null,Object? highlightStrength = null,Object? blushStrength = null,Object? detailLevel = null,}) {
  return _then(_self.copyWith(
outlineStrength: null == outlineStrength ? _self.outlineStrength : outlineStrength // ignore: cast_nullable_to_non_nullable
as double,shadowStrength: null == shadowStrength ? _self.shadowStrength : shadowStrength // ignore: cast_nullable_to_non_nullable
as double,highlightStrength: null == highlightStrength ? _self.highlightStrength : highlightStrength // ignore: cast_nullable_to_non_nullable
as double,blushStrength: null == blushStrength ? _self.blushStrength : blushStrength // ignore: cast_nullable_to_non_nullable
as double,detailLevel: null == detailLevel ? _self.detailLevel : detailLevel // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetRenderStyleDto].
extension PetRenderStyleDtoPatterns on PetRenderStyleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetRenderStyleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetRenderStyleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetRenderStyleDto value)  $default,){
final _that = this;
switch (_that) {
case _PetRenderStyleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetRenderStyleDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetRenderStyleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double outlineStrength,  double shadowStrength,  double highlightStrength,  double blushStrength,  int detailLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetRenderStyleDto() when $default != null:
return $default(_that.outlineStrength,_that.shadowStrength,_that.highlightStrength,_that.blushStrength,_that.detailLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double outlineStrength,  double shadowStrength,  double highlightStrength,  double blushStrength,  int detailLevel)  $default,) {final _that = this;
switch (_that) {
case _PetRenderStyleDto():
return $default(_that.outlineStrength,_that.shadowStrength,_that.highlightStrength,_that.blushStrength,_that.detailLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double outlineStrength,  double shadowStrength,  double highlightStrength,  double blushStrength,  int detailLevel)?  $default,) {final _that = this;
switch (_that) {
case _PetRenderStyleDto() when $default != null:
return $default(_that.outlineStrength,_that.shadowStrength,_that.highlightStrength,_that.blushStrength,_that.detailLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetRenderStyleDto implements PetRenderStyleDto {
  const _PetRenderStyleDto({required this.outlineStrength, required this.shadowStrength, required this.highlightStrength, required this.blushStrength, required this.detailLevel});
  factory _PetRenderStyleDto.fromJson(Map<String, dynamic> json) => _$PetRenderStyleDtoFromJson(json);

@override final  double outlineStrength;
@override final  double shadowStrength;
@override final  double highlightStrength;
@override final  double blushStrength;
@override final  int detailLevel;

/// Create a copy of PetRenderStyleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetRenderStyleDtoCopyWith<_PetRenderStyleDto> get copyWith => __$PetRenderStyleDtoCopyWithImpl<_PetRenderStyleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetRenderStyleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetRenderStyleDto&&(identical(other.outlineStrength, outlineStrength) || other.outlineStrength == outlineStrength)&&(identical(other.shadowStrength, shadowStrength) || other.shadowStrength == shadowStrength)&&(identical(other.highlightStrength, highlightStrength) || other.highlightStrength == highlightStrength)&&(identical(other.blushStrength, blushStrength) || other.blushStrength == blushStrength)&&(identical(other.detailLevel, detailLevel) || other.detailLevel == detailLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,outlineStrength,shadowStrength,highlightStrength,blushStrength,detailLevel);

@override
String toString() {
  return 'PetRenderStyleDto(outlineStrength: $outlineStrength, shadowStrength: $shadowStrength, highlightStrength: $highlightStrength, blushStrength: $blushStrength, detailLevel: $detailLevel)';
}


}

/// @nodoc
abstract mixin class _$PetRenderStyleDtoCopyWith<$Res> implements $PetRenderStyleDtoCopyWith<$Res> {
  factory _$PetRenderStyleDtoCopyWith(_PetRenderStyleDto value, $Res Function(_PetRenderStyleDto) _then) = __$PetRenderStyleDtoCopyWithImpl;
@override @useResult
$Res call({
 double outlineStrength, double shadowStrength, double highlightStrength, double blushStrength, int detailLevel
});




}
/// @nodoc
class __$PetRenderStyleDtoCopyWithImpl<$Res>
    implements _$PetRenderStyleDtoCopyWith<$Res> {
  __$PetRenderStyleDtoCopyWithImpl(this._self, this._then);

  final _PetRenderStyleDto _self;
  final $Res Function(_PetRenderStyleDto) _then;

/// Create a copy of PetRenderStyleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outlineStrength = null,Object? shadowStrength = null,Object? highlightStrength = null,Object? blushStrength = null,Object? detailLevel = null,}) {
  return _then(_PetRenderStyleDto(
outlineStrength: null == outlineStrength ? _self.outlineStrength : outlineStrength // ignore: cast_nullable_to_non_nullable
as double,shadowStrength: null == shadowStrength ? _self.shadowStrength : shadowStrength // ignore: cast_nullable_to_non_nullable
as double,highlightStrength: null == highlightStrength ? _self.highlightStrength : highlightStrength // ignore: cast_nullable_to_non_nullable
as double,blushStrength: null == blushStrength ? _self.blushStrength : blushStrength // ignore: cast_nullable_to_non_nullable
as double,detailLevel: null == detailLevel ? _self.detailLevel : detailLevel // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PetMorphologyDto {

 String get bodyShape; double get headScale; double get chubbiness; String get earType; double get earSize; double get earAngle; String get pawType; double get limbLength; double get limbThickness; String get tailType; double get tailLength; double get tailCurl;
/// Create a copy of PetMorphologyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetMorphologyDtoCopyWith<PetMorphologyDto> get copyWith => _$PetMorphologyDtoCopyWithImpl<PetMorphologyDto>(this as PetMorphologyDto, _$identity);

  /// Serializes this PetMorphologyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetMorphologyDto&&(identical(other.bodyShape, bodyShape) || other.bodyShape == bodyShape)&&(identical(other.headScale, headScale) || other.headScale == headScale)&&(identical(other.chubbiness, chubbiness) || other.chubbiness == chubbiness)&&(identical(other.earType, earType) || other.earType == earType)&&(identical(other.earSize, earSize) || other.earSize == earSize)&&(identical(other.earAngle, earAngle) || other.earAngle == earAngle)&&(identical(other.pawType, pawType) || other.pawType == pawType)&&(identical(other.limbLength, limbLength) || other.limbLength == limbLength)&&(identical(other.limbThickness, limbThickness) || other.limbThickness == limbThickness)&&(identical(other.tailType, tailType) || other.tailType == tailType)&&(identical(other.tailLength, tailLength) || other.tailLength == tailLength)&&(identical(other.tailCurl, tailCurl) || other.tailCurl == tailCurl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bodyShape,headScale,chubbiness,earType,earSize,earAngle,pawType,limbLength,limbThickness,tailType,tailLength,tailCurl);

@override
String toString() {
  return 'PetMorphologyDto(bodyShape: $bodyShape, headScale: $headScale, chubbiness: $chubbiness, earType: $earType, earSize: $earSize, earAngle: $earAngle, pawType: $pawType, limbLength: $limbLength, limbThickness: $limbThickness, tailType: $tailType, tailLength: $tailLength, tailCurl: $tailCurl)';
}


}

/// @nodoc
abstract mixin class $PetMorphologyDtoCopyWith<$Res>  {
  factory $PetMorphologyDtoCopyWith(PetMorphologyDto value, $Res Function(PetMorphologyDto) _then) = _$PetMorphologyDtoCopyWithImpl;
@useResult
$Res call({
 String bodyShape, double headScale, double chubbiness, String earType, double earSize, double earAngle, String pawType, double limbLength, double limbThickness, String tailType, double tailLength, double tailCurl
});




}
/// @nodoc
class _$PetMorphologyDtoCopyWithImpl<$Res>
    implements $PetMorphologyDtoCopyWith<$Res> {
  _$PetMorphologyDtoCopyWithImpl(this._self, this._then);

  final PetMorphologyDto _self;
  final $Res Function(PetMorphologyDto) _then;

/// Create a copy of PetMorphologyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bodyShape = null,Object? headScale = null,Object? chubbiness = null,Object? earType = null,Object? earSize = null,Object? earAngle = null,Object? pawType = null,Object? limbLength = null,Object? limbThickness = null,Object? tailType = null,Object? tailLength = null,Object? tailCurl = null,}) {
  return _then(_self.copyWith(
bodyShape: null == bodyShape ? _self.bodyShape : bodyShape // ignore: cast_nullable_to_non_nullable
as String,headScale: null == headScale ? _self.headScale : headScale // ignore: cast_nullable_to_non_nullable
as double,chubbiness: null == chubbiness ? _self.chubbiness : chubbiness // ignore: cast_nullable_to_non_nullable
as double,earType: null == earType ? _self.earType : earType // ignore: cast_nullable_to_non_nullable
as String,earSize: null == earSize ? _self.earSize : earSize // ignore: cast_nullable_to_non_nullable
as double,earAngle: null == earAngle ? _self.earAngle : earAngle // ignore: cast_nullable_to_non_nullable
as double,pawType: null == pawType ? _self.pawType : pawType // ignore: cast_nullable_to_non_nullable
as String,limbLength: null == limbLength ? _self.limbLength : limbLength // ignore: cast_nullable_to_non_nullable
as double,limbThickness: null == limbThickness ? _self.limbThickness : limbThickness // ignore: cast_nullable_to_non_nullable
as double,tailType: null == tailType ? _self.tailType : tailType // ignore: cast_nullable_to_non_nullable
as String,tailLength: null == tailLength ? _self.tailLength : tailLength // ignore: cast_nullable_to_non_nullable
as double,tailCurl: null == tailCurl ? _self.tailCurl : tailCurl // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PetMorphologyDto].
extension PetMorphologyDtoPatterns on PetMorphologyDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetMorphologyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetMorphologyDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetMorphologyDto value)  $default,){
final _that = this;
switch (_that) {
case _PetMorphologyDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetMorphologyDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetMorphologyDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bodyShape,  double headScale,  double chubbiness,  String earType,  double earSize,  double earAngle,  String pawType,  double limbLength,  double limbThickness,  String tailType,  double tailLength,  double tailCurl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetMorphologyDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bodyShape,  double headScale,  double chubbiness,  String earType,  double earSize,  double earAngle,  String pawType,  double limbLength,  double limbThickness,  String tailType,  double tailLength,  double tailCurl)  $default,) {final _that = this;
switch (_that) {
case _PetMorphologyDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bodyShape,  double headScale,  double chubbiness,  String earType,  double earSize,  double earAngle,  String pawType,  double limbLength,  double limbThickness,  String tailType,  double tailLength,  double tailCurl)?  $default,) {final _that = this;
switch (_that) {
case _PetMorphologyDto() when $default != null:
return $default(_that.bodyShape,_that.headScale,_that.chubbiness,_that.earType,_that.earSize,_that.earAngle,_that.pawType,_that.limbLength,_that.limbThickness,_that.tailType,_that.tailLength,_that.tailCurl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetMorphologyDto implements PetMorphologyDto {
  const _PetMorphologyDto({required this.bodyShape, required this.headScale, required this.chubbiness, required this.earType, required this.earSize, required this.earAngle, required this.pawType, required this.limbLength, required this.limbThickness, required this.tailType, required this.tailLength, required this.tailCurl});
  factory _PetMorphologyDto.fromJson(Map<String, dynamic> json) => _$PetMorphologyDtoFromJson(json);

@override final  String bodyShape;
@override final  double headScale;
@override final  double chubbiness;
@override final  String earType;
@override final  double earSize;
@override final  double earAngle;
@override final  String pawType;
@override final  double limbLength;
@override final  double limbThickness;
@override final  String tailType;
@override final  double tailLength;
@override final  double tailCurl;

/// Create a copy of PetMorphologyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetMorphologyDtoCopyWith<_PetMorphologyDto> get copyWith => __$PetMorphologyDtoCopyWithImpl<_PetMorphologyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetMorphologyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetMorphologyDto&&(identical(other.bodyShape, bodyShape) || other.bodyShape == bodyShape)&&(identical(other.headScale, headScale) || other.headScale == headScale)&&(identical(other.chubbiness, chubbiness) || other.chubbiness == chubbiness)&&(identical(other.earType, earType) || other.earType == earType)&&(identical(other.earSize, earSize) || other.earSize == earSize)&&(identical(other.earAngle, earAngle) || other.earAngle == earAngle)&&(identical(other.pawType, pawType) || other.pawType == pawType)&&(identical(other.limbLength, limbLength) || other.limbLength == limbLength)&&(identical(other.limbThickness, limbThickness) || other.limbThickness == limbThickness)&&(identical(other.tailType, tailType) || other.tailType == tailType)&&(identical(other.tailLength, tailLength) || other.tailLength == tailLength)&&(identical(other.tailCurl, tailCurl) || other.tailCurl == tailCurl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bodyShape,headScale,chubbiness,earType,earSize,earAngle,pawType,limbLength,limbThickness,tailType,tailLength,tailCurl);

@override
String toString() {
  return 'PetMorphologyDto(bodyShape: $bodyShape, headScale: $headScale, chubbiness: $chubbiness, earType: $earType, earSize: $earSize, earAngle: $earAngle, pawType: $pawType, limbLength: $limbLength, limbThickness: $limbThickness, tailType: $tailType, tailLength: $tailLength, tailCurl: $tailCurl)';
}


}

/// @nodoc
abstract mixin class _$PetMorphologyDtoCopyWith<$Res> implements $PetMorphologyDtoCopyWith<$Res> {
  factory _$PetMorphologyDtoCopyWith(_PetMorphologyDto value, $Res Function(_PetMorphologyDto) _then) = __$PetMorphologyDtoCopyWithImpl;
@override @useResult
$Res call({
 String bodyShape, double headScale, double chubbiness, String earType, double earSize, double earAngle, String pawType, double limbLength, double limbThickness, String tailType, double tailLength, double tailCurl
});




}
/// @nodoc
class __$PetMorphologyDtoCopyWithImpl<$Res>
    implements _$PetMorphologyDtoCopyWith<$Res> {
  __$PetMorphologyDtoCopyWithImpl(this._self, this._then);

  final _PetMorphologyDto _self;
  final $Res Function(_PetMorphologyDto) _then;

/// Create a copy of PetMorphologyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bodyShape = null,Object? headScale = null,Object? chubbiness = null,Object? earType = null,Object? earSize = null,Object? earAngle = null,Object? pawType = null,Object? limbLength = null,Object? limbThickness = null,Object? tailType = null,Object? tailLength = null,Object? tailCurl = null,}) {
  return _then(_PetMorphologyDto(
bodyShape: null == bodyShape ? _self.bodyShape : bodyShape // ignore: cast_nullable_to_non_nullable
as String,headScale: null == headScale ? _self.headScale : headScale // ignore: cast_nullable_to_non_nullable
as double,chubbiness: null == chubbiness ? _self.chubbiness : chubbiness // ignore: cast_nullable_to_non_nullable
as double,earType: null == earType ? _self.earType : earType // ignore: cast_nullable_to_non_nullable
as String,earSize: null == earSize ? _self.earSize : earSize // ignore: cast_nullable_to_non_nullable
as double,earAngle: null == earAngle ? _self.earAngle : earAngle // ignore: cast_nullable_to_non_nullable
as double,pawType: null == pawType ? _self.pawType : pawType // ignore: cast_nullable_to_non_nullable
as String,limbLength: null == limbLength ? _self.limbLength : limbLength // ignore: cast_nullable_to_non_nullable
as double,limbThickness: null == limbThickness ? _self.limbThickness : limbThickness // ignore: cast_nullable_to_non_nullable
as double,tailType: null == tailType ? _self.tailType : tailType // ignore: cast_nullable_to_non_nullable
as String,tailLength: null == tailLength ? _self.tailLength : tailLength // ignore: cast_nullable_to_non_nullable
as double,tailCurl: null == tailCurl ? _self.tailCurl : tailCurl // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PetFaceDnaDto {

 String get eyeType; double get eyeSize; double get eyeSpacing; double get eyeTilt; String get noseType; String get mouthType; String get cheekType; String get muzzleType; double get muzzleSize;
/// Create a copy of PetFaceDnaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetFaceDnaDtoCopyWith<PetFaceDnaDto> get copyWith => _$PetFaceDnaDtoCopyWithImpl<PetFaceDnaDto>(this as PetFaceDnaDto, _$identity);

  /// Serializes this PetFaceDnaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetFaceDnaDto&&(identical(other.eyeType, eyeType) || other.eyeType == eyeType)&&(identical(other.eyeSize, eyeSize) || other.eyeSize == eyeSize)&&(identical(other.eyeSpacing, eyeSpacing) || other.eyeSpacing == eyeSpacing)&&(identical(other.eyeTilt, eyeTilt) || other.eyeTilt == eyeTilt)&&(identical(other.noseType, noseType) || other.noseType == noseType)&&(identical(other.mouthType, mouthType) || other.mouthType == mouthType)&&(identical(other.cheekType, cheekType) || other.cheekType == cheekType)&&(identical(other.muzzleType, muzzleType) || other.muzzleType == muzzleType)&&(identical(other.muzzleSize, muzzleSize) || other.muzzleSize == muzzleSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eyeType,eyeSize,eyeSpacing,eyeTilt,noseType,mouthType,cheekType,muzzleType,muzzleSize);

@override
String toString() {
  return 'PetFaceDnaDto(eyeType: $eyeType, eyeSize: $eyeSize, eyeSpacing: $eyeSpacing, eyeTilt: $eyeTilt, noseType: $noseType, mouthType: $mouthType, cheekType: $cheekType, muzzleType: $muzzleType, muzzleSize: $muzzleSize)';
}


}

/// @nodoc
abstract mixin class $PetFaceDnaDtoCopyWith<$Res>  {
  factory $PetFaceDnaDtoCopyWith(PetFaceDnaDto value, $Res Function(PetFaceDnaDto) _then) = _$PetFaceDnaDtoCopyWithImpl;
@useResult
$Res call({
 String eyeType, double eyeSize, double eyeSpacing, double eyeTilt, String noseType, String mouthType, String cheekType, String muzzleType, double muzzleSize
});




}
/// @nodoc
class _$PetFaceDnaDtoCopyWithImpl<$Res>
    implements $PetFaceDnaDtoCopyWith<$Res> {
  _$PetFaceDnaDtoCopyWithImpl(this._self, this._then);

  final PetFaceDnaDto _self;
  final $Res Function(PetFaceDnaDto) _then;

/// Create a copy of PetFaceDnaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eyeType = null,Object? eyeSize = null,Object? eyeSpacing = null,Object? eyeTilt = null,Object? noseType = null,Object? mouthType = null,Object? cheekType = null,Object? muzzleType = null,Object? muzzleSize = null,}) {
  return _then(_self.copyWith(
eyeType: null == eyeType ? _self.eyeType : eyeType // ignore: cast_nullable_to_non_nullable
as String,eyeSize: null == eyeSize ? _self.eyeSize : eyeSize // ignore: cast_nullable_to_non_nullable
as double,eyeSpacing: null == eyeSpacing ? _self.eyeSpacing : eyeSpacing // ignore: cast_nullable_to_non_nullable
as double,eyeTilt: null == eyeTilt ? _self.eyeTilt : eyeTilt // ignore: cast_nullable_to_non_nullable
as double,noseType: null == noseType ? _self.noseType : noseType // ignore: cast_nullable_to_non_nullable
as String,mouthType: null == mouthType ? _self.mouthType : mouthType // ignore: cast_nullable_to_non_nullable
as String,cheekType: null == cheekType ? _self.cheekType : cheekType // ignore: cast_nullable_to_non_nullable
as String,muzzleType: null == muzzleType ? _self.muzzleType : muzzleType // ignore: cast_nullable_to_non_nullable
as String,muzzleSize: null == muzzleSize ? _self.muzzleSize : muzzleSize // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PetFaceDnaDto].
extension PetFaceDnaDtoPatterns on PetFaceDnaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetFaceDnaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetFaceDnaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetFaceDnaDto value)  $default,){
final _that = this;
switch (_that) {
case _PetFaceDnaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetFaceDnaDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetFaceDnaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eyeType,  double eyeSize,  double eyeSpacing,  double eyeTilt,  String noseType,  String mouthType,  String cheekType,  String muzzleType,  double muzzleSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetFaceDnaDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eyeType,  double eyeSize,  double eyeSpacing,  double eyeTilt,  String noseType,  String mouthType,  String cheekType,  String muzzleType,  double muzzleSize)  $default,) {final _that = this;
switch (_that) {
case _PetFaceDnaDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eyeType,  double eyeSize,  double eyeSpacing,  double eyeTilt,  String noseType,  String mouthType,  String cheekType,  String muzzleType,  double muzzleSize)?  $default,) {final _that = this;
switch (_that) {
case _PetFaceDnaDto() when $default != null:
return $default(_that.eyeType,_that.eyeSize,_that.eyeSpacing,_that.eyeTilt,_that.noseType,_that.mouthType,_that.cheekType,_that.muzzleType,_that.muzzleSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetFaceDnaDto implements PetFaceDnaDto {
  const _PetFaceDnaDto({required this.eyeType, required this.eyeSize, required this.eyeSpacing, required this.eyeTilt, required this.noseType, required this.mouthType, required this.cheekType, required this.muzzleType, required this.muzzleSize});
  factory _PetFaceDnaDto.fromJson(Map<String, dynamic> json) => _$PetFaceDnaDtoFromJson(json);

@override final  String eyeType;
@override final  double eyeSize;
@override final  double eyeSpacing;
@override final  double eyeTilt;
@override final  String noseType;
@override final  String mouthType;
@override final  String cheekType;
@override final  String muzzleType;
@override final  double muzzleSize;

/// Create a copy of PetFaceDnaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetFaceDnaDtoCopyWith<_PetFaceDnaDto> get copyWith => __$PetFaceDnaDtoCopyWithImpl<_PetFaceDnaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetFaceDnaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetFaceDnaDto&&(identical(other.eyeType, eyeType) || other.eyeType == eyeType)&&(identical(other.eyeSize, eyeSize) || other.eyeSize == eyeSize)&&(identical(other.eyeSpacing, eyeSpacing) || other.eyeSpacing == eyeSpacing)&&(identical(other.eyeTilt, eyeTilt) || other.eyeTilt == eyeTilt)&&(identical(other.noseType, noseType) || other.noseType == noseType)&&(identical(other.mouthType, mouthType) || other.mouthType == mouthType)&&(identical(other.cheekType, cheekType) || other.cheekType == cheekType)&&(identical(other.muzzleType, muzzleType) || other.muzzleType == muzzleType)&&(identical(other.muzzleSize, muzzleSize) || other.muzzleSize == muzzleSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eyeType,eyeSize,eyeSpacing,eyeTilt,noseType,mouthType,cheekType,muzzleType,muzzleSize);

@override
String toString() {
  return 'PetFaceDnaDto(eyeType: $eyeType, eyeSize: $eyeSize, eyeSpacing: $eyeSpacing, eyeTilt: $eyeTilt, noseType: $noseType, mouthType: $mouthType, cheekType: $cheekType, muzzleType: $muzzleType, muzzleSize: $muzzleSize)';
}


}

/// @nodoc
abstract mixin class _$PetFaceDnaDtoCopyWith<$Res> implements $PetFaceDnaDtoCopyWith<$Res> {
  factory _$PetFaceDnaDtoCopyWith(_PetFaceDnaDto value, $Res Function(_PetFaceDnaDto) _then) = __$PetFaceDnaDtoCopyWithImpl;
@override @useResult
$Res call({
 String eyeType, double eyeSize, double eyeSpacing, double eyeTilt, String noseType, String mouthType, String cheekType, String muzzleType, double muzzleSize
});




}
/// @nodoc
class __$PetFaceDnaDtoCopyWithImpl<$Res>
    implements _$PetFaceDnaDtoCopyWith<$Res> {
  __$PetFaceDnaDtoCopyWithImpl(this._self, this._then);

  final _PetFaceDnaDto _self;
  final $Res Function(_PetFaceDnaDto) _then;

/// Create a copy of PetFaceDnaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eyeType = null,Object? eyeSize = null,Object? eyeSpacing = null,Object? eyeTilt = null,Object? noseType = null,Object? mouthType = null,Object? cheekType = null,Object? muzzleType = null,Object? muzzleSize = null,}) {
  return _then(_PetFaceDnaDto(
eyeType: null == eyeType ? _self.eyeType : eyeType // ignore: cast_nullable_to_non_nullable
as String,eyeSize: null == eyeSize ? _self.eyeSize : eyeSize // ignore: cast_nullable_to_non_nullable
as double,eyeSpacing: null == eyeSpacing ? _self.eyeSpacing : eyeSpacing // ignore: cast_nullable_to_non_nullable
as double,eyeTilt: null == eyeTilt ? _self.eyeTilt : eyeTilt // ignore: cast_nullable_to_non_nullable
as double,noseType: null == noseType ? _self.noseType : noseType // ignore: cast_nullable_to_non_nullable
as String,mouthType: null == mouthType ? _self.mouthType : mouthType // ignore: cast_nullable_to_non_nullable
as String,cheekType: null == cheekType ? _self.cheekType : cheekType // ignore: cast_nullable_to_non_nullable
as String,muzzleType: null == muzzleType ? _self.muzzleType : muzzleType // ignore: cast_nullable_to_non_nullable
as String,muzzleSize: null == muzzleSize ? _self.muzzleSize : muzzleSize // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PetPatternDnaDto {

 String get patternType; double get density; double get scale; int get seedOffset;
/// Create a copy of PetPatternDnaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetPatternDnaDtoCopyWith<PetPatternDnaDto> get copyWith => _$PetPatternDnaDtoCopyWithImpl<PetPatternDnaDto>(this as PetPatternDnaDto, _$identity);

  /// Serializes this PetPatternDnaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetPatternDnaDto&&(identical(other.patternType, patternType) || other.patternType == patternType)&&(identical(other.density, density) || other.density == density)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.seedOffset, seedOffset) || other.seedOffset == seedOffset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,patternType,density,scale,seedOffset);

@override
String toString() {
  return 'PetPatternDnaDto(patternType: $patternType, density: $density, scale: $scale, seedOffset: $seedOffset)';
}


}

/// @nodoc
abstract mixin class $PetPatternDnaDtoCopyWith<$Res>  {
  factory $PetPatternDnaDtoCopyWith(PetPatternDnaDto value, $Res Function(PetPatternDnaDto) _then) = _$PetPatternDnaDtoCopyWithImpl;
@useResult
$Res call({
 String patternType, double density, double scale, int seedOffset
});




}
/// @nodoc
class _$PetPatternDnaDtoCopyWithImpl<$Res>
    implements $PetPatternDnaDtoCopyWith<$Res> {
  _$PetPatternDnaDtoCopyWithImpl(this._self, this._then);

  final PetPatternDnaDto _self;
  final $Res Function(PetPatternDnaDto) _then;

/// Create a copy of PetPatternDnaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? patternType = null,Object? density = null,Object? scale = null,Object? seedOffset = null,}) {
  return _then(_self.copyWith(
patternType: null == patternType ? _self.patternType : patternType // ignore: cast_nullable_to_non_nullable
as String,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,seedOffset: null == seedOffset ? _self.seedOffset : seedOffset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetPatternDnaDto].
extension PetPatternDnaDtoPatterns on PetPatternDnaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetPatternDnaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetPatternDnaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetPatternDnaDto value)  $default,){
final _that = this;
switch (_that) {
case _PetPatternDnaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetPatternDnaDto value)?  $default,){
final _that = this;
switch (_that) {
case _PetPatternDnaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String patternType,  double density,  double scale,  int seedOffset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetPatternDnaDto() when $default != null:
return $default(_that.patternType,_that.density,_that.scale,_that.seedOffset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String patternType,  double density,  double scale,  int seedOffset)  $default,) {final _that = this;
switch (_that) {
case _PetPatternDnaDto():
return $default(_that.patternType,_that.density,_that.scale,_that.seedOffset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String patternType,  double density,  double scale,  int seedOffset)?  $default,) {final _that = this;
switch (_that) {
case _PetPatternDnaDto() when $default != null:
return $default(_that.patternType,_that.density,_that.scale,_that.seedOffset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetPatternDnaDto implements PetPatternDnaDto {
  const _PetPatternDnaDto({required this.patternType, required this.density, required this.scale, required this.seedOffset});
  factory _PetPatternDnaDto.fromJson(Map<String, dynamic> json) => _$PetPatternDnaDtoFromJson(json);

@override final  String patternType;
@override final  double density;
@override final  double scale;
@override final  int seedOffset;

/// Create a copy of PetPatternDnaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetPatternDnaDtoCopyWith<_PetPatternDnaDto> get copyWith => __$PetPatternDnaDtoCopyWithImpl<_PetPatternDnaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetPatternDnaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetPatternDnaDto&&(identical(other.patternType, patternType) || other.patternType == patternType)&&(identical(other.density, density) || other.density == density)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.seedOffset, seedOffset) || other.seedOffset == seedOffset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,patternType,density,scale,seedOffset);

@override
String toString() {
  return 'PetPatternDnaDto(patternType: $patternType, density: $density, scale: $scale, seedOffset: $seedOffset)';
}


}

/// @nodoc
abstract mixin class _$PetPatternDnaDtoCopyWith<$Res> implements $PetPatternDnaDtoCopyWith<$Res> {
  factory _$PetPatternDnaDtoCopyWith(_PetPatternDnaDto value, $Res Function(_PetPatternDnaDto) _then) = __$PetPatternDnaDtoCopyWithImpl;
@override @useResult
$Res call({
 String patternType, double density, double scale, int seedOffset
});




}
/// @nodoc
class __$PetPatternDnaDtoCopyWithImpl<$Res>
    implements _$PetPatternDnaDtoCopyWith<$Res> {
  __$PetPatternDnaDtoCopyWithImpl(this._self, this._then);

  final _PetPatternDnaDto _self;
  final $Res Function(_PetPatternDnaDto) _then;

/// Create a copy of PetPatternDnaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? patternType = null,Object? density = null,Object? scale = null,Object? seedOffset = null,}) {
  return _then(_PetPatternDnaDto(
patternType: null == patternType ? _self.patternType : patternType // ignore: cast_nullable_to_non_nullable
as String,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,seedOffset: null == seedOffset ? _self.seedOffset : seedOffset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
