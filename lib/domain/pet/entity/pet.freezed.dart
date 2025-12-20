// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Pet {

 int get schemaVersion; PetId get id;/// Seed needed for "history" and debugging, but visual fix via saved DNA.
 PetSeed get seed;/// Saved DNA — to not change pet schema version in the future.
 PetDna get dna; DateTime get createdAt; DateTime get lastSeenAt; PetStates get states; PetLifecycle get lifecycle; EquippedCosmetics get cosmetics;
/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetCopyWith<Pet> get copyWith => _$PetCopyWithImpl<Pet>(this as Pet, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pet&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.dna, dna) || other.dna == dna)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt)&&(identical(other.states, states) || other.states == states)&&(identical(other.lifecycle, lifecycle) || other.lifecycle == lifecycle)&&(identical(other.cosmetics, cosmetics) || other.cosmetics == cosmetics));
}


@override
int get hashCode => Object.hash(runtimeType,schemaVersion,id,seed,dna,createdAt,lastSeenAt,states,lifecycle,cosmetics);

@override
String toString() {
  return 'Pet(schemaVersion: $schemaVersion, id: $id, seed: $seed, dna: $dna, createdAt: $createdAt, lastSeenAt: $lastSeenAt, states: $states, lifecycle: $lifecycle, cosmetics: $cosmetics)';
}


}

/// @nodoc
abstract mixin class $PetCopyWith<$Res>  {
  factory $PetCopyWith(Pet value, $Res Function(Pet) _then) = _$PetCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, PetId id, PetSeed seed, PetDna dna, DateTime createdAt, DateTime lastSeenAt, PetStates states, PetLifecycle lifecycle, EquippedCosmetics cosmetics
});


$PetIdCopyWith<$Res> get id;$PetSeedCopyWith<$Res> get seed;$PetDnaCopyWith<$Res> get dna;$PetStatesCopyWith<$Res> get states;$PetLifecycleCopyWith<$Res> get lifecycle;$EquippedCosmeticsCopyWith<$Res> get cosmetics;

}
/// @nodoc
class _$PetCopyWithImpl<$Res>
    implements $PetCopyWith<$Res> {
  _$PetCopyWithImpl(this._self, this._then);

  final Pet _self;
  final $Res Function(Pet) _then;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? id = null,Object? seed = null,Object? dna = null,Object? createdAt = null,Object? lastSeenAt = null,Object? states = null,Object? lifecycle = null,Object? cosmetics = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as PetId,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as PetSeed,dna: null == dna ? _self.dna : dna // ignore: cast_nullable_to_non_nullable
as PetDna,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenAt: null == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as PetStates,lifecycle: null == lifecycle ? _self.lifecycle : lifecycle // ignore: cast_nullable_to_non_nullable
as PetLifecycle,cosmetics: null == cosmetics ? _self.cosmetics : cosmetics // ignore: cast_nullable_to_non_nullable
as EquippedCosmetics,
  ));
}
/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetIdCopyWith<$Res> get id {
  
  return $PetIdCopyWith<$Res>(_self.id, (value) {
    return _then(_self.copyWith(id: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetSeedCopyWith<$Res> get seed {
  
  return $PetSeedCopyWith<$Res>(_self.seed, (value) {
    return _then(_self.copyWith(seed: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDnaCopyWith<$Res> get dna {
  
  return $PetDnaCopyWith<$Res>(_self.dna, (value) {
    return _then(_self.copyWith(dna: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetStatesCopyWith<$Res> get states {
  
  return $PetStatesCopyWith<$Res>(_self.states, (value) {
    return _then(_self.copyWith(states: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetLifecycleCopyWith<$Res> get lifecycle {
  
  return $PetLifecycleCopyWith<$Res>(_self.lifecycle, (value) {
    return _then(_self.copyWith(lifecycle: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquippedCosmeticsCopyWith<$Res> get cosmetics {
  
  return $EquippedCosmeticsCopyWith<$Res>(_self.cosmetics, (value) {
    return _then(_self.copyWith(cosmetics: value));
  });
}
}


/// Adds pattern-matching-related methods to [Pet].
extension PetPatterns on Pet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pet value)  $default,){
final _that = this;
switch (_that) {
case _Pet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pet value)?  $default,){
final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  PetId id,  PetSeed seed,  PetDna dna,  DateTime createdAt,  DateTime lastSeenAt,  PetStates states,  PetLifecycle lifecycle,  EquippedCosmetics cosmetics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  PetId id,  PetSeed seed,  PetDna dna,  DateTime createdAt,  DateTime lastSeenAt,  PetStates states,  PetLifecycle lifecycle,  EquippedCosmetics cosmetics)  $default,) {final _that = this;
switch (_that) {
case _Pet():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  PetId id,  PetSeed seed,  PetDna dna,  DateTime createdAt,  DateTime lastSeenAt,  PetStates states,  PetLifecycle lifecycle,  EquippedCosmetics cosmetics)?  $default,) {final _that = this;
switch (_that) {
case _Pet() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.seed,_that.dna,_that.createdAt,_that.lastSeenAt,_that.states,_that.lifecycle,_that.cosmetics);case _:
  return null;

}
}

}

/// @nodoc


class _Pet extends Pet {
  const _Pet({this.schemaVersion = 1, this.id = const PetId.primary(), required this.seed, required this.dna, required this.createdAt, required this.lastSeenAt, this.states = const PetStates(), this.lifecycle = const PetLifecycle(), this.cosmetics = const EquippedCosmetics()}): super._();
  

@override@JsonKey() final  int schemaVersion;
@override@JsonKey() final  PetId id;
/// Seed needed for "history" and debugging, but visual fix via saved DNA.
@override final  PetSeed seed;
/// Saved DNA — to not change pet schema version in the future.
@override final  PetDna dna;
@override final  DateTime createdAt;
@override final  DateTime lastSeenAt;
@override@JsonKey() final  PetStates states;
@override@JsonKey() final  PetLifecycle lifecycle;
@override@JsonKey() final  EquippedCosmetics cosmetics;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetCopyWith<_Pet> get copyWith => __$PetCopyWithImpl<_Pet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pet&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.dna, dna) || other.dna == dna)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt)&&(identical(other.states, states) || other.states == states)&&(identical(other.lifecycle, lifecycle) || other.lifecycle == lifecycle)&&(identical(other.cosmetics, cosmetics) || other.cosmetics == cosmetics));
}


@override
int get hashCode => Object.hash(runtimeType,schemaVersion,id,seed,dna,createdAt,lastSeenAt,states,lifecycle,cosmetics);

@override
String toString() {
  return 'Pet(schemaVersion: $schemaVersion, id: $id, seed: $seed, dna: $dna, createdAt: $createdAt, lastSeenAt: $lastSeenAt, states: $states, lifecycle: $lifecycle, cosmetics: $cosmetics)';
}


}

/// @nodoc
abstract mixin class _$PetCopyWith<$Res> implements $PetCopyWith<$Res> {
  factory _$PetCopyWith(_Pet value, $Res Function(_Pet) _then) = __$PetCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, PetId id, PetSeed seed, PetDna dna, DateTime createdAt, DateTime lastSeenAt, PetStates states, PetLifecycle lifecycle, EquippedCosmetics cosmetics
});


@override $PetIdCopyWith<$Res> get id;@override $PetSeedCopyWith<$Res> get seed;@override $PetDnaCopyWith<$Res> get dna;@override $PetStatesCopyWith<$Res> get states;@override $PetLifecycleCopyWith<$Res> get lifecycle;@override $EquippedCosmeticsCopyWith<$Res> get cosmetics;

}
/// @nodoc
class __$PetCopyWithImpl<$Res>
    implements _$PetCopyWith<$Res> {
  __$PetCopyWithImpl(this._self, this._then);

  final _Pet _self;
  final $Res Function(_Pet) _then;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? id = null,Object? seed = null,Object? dna = null,Object? createdAt = null,Object? lastSeenAt = null,Object? states = null,Object? lifecycle = null,Object? cosmetics = null,}) {
  return _then(_Pet(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as PetId,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as PetSeed,dna: null == dna ? _self.dna : dna // ignore: cast_nullable_to_non_nullable
as PetDna,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenAt: null == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as PetStates,lifecycle: null == lifecycle ? _self.lifecycle : lifecycle // ignore: cast_nullable_to_non_nullable
as PetLifecycle,cosmetics: null == cosmetics ? _self.cosmetics : cosmetics // ignore: cast_nullable_to_non_nullable
as EquippedCosmetics,
  ));
}

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetIdCopyWith<$Res> get id {
  
  return $PetIdCopyWith<$Res>(_self.id, (value) {
    return _then(_self.copyWith(id: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetSeedCopyWith<$Res> get seed {
  
  return $PetSeedCopyWith<$Res>(_self.seed, (value) {
    return _then(_self.copyWith(seed: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDnaCopyWith<$Res> get dna {
  
  return $PetDnaCopyWith<$Res>(_self.dna, (value) {
    return _then(_self.copyWith(dna: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetStatesCopyWith<$Res> get states {
  
  return $PetStatesCopyWith<$Res>(_self.states, (value) {
    return _then(_self.copyWith(states: value));
  });
}/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetLifecycleCopyWith<$Res> get lifecycle {
  
  return $PetLifecycleCopyWith<$Res>(_self.lifecycle, (value) {
    return _then(_self.copyWith(lifecycle: value));
  });
}/// Create a copy of Pet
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
