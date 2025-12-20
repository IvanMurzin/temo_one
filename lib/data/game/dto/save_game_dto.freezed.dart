// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_game_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaveGameDto {

 int get schemaVersion; PetDto get pet; WalletDto get wallet; InventoryDto get inventory; String get lastSeenUtc;// ISO 8601 UTC string
 GameConfigDto get configSnapshot;
/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveGameDtoCopyWith<SaveGameDto> get copyWith => _$SaveGameDtoCopyWithImpl<SaveGameDto>(this as SaveGameDto, _$identity);

  /// Serializes this SaveGameDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveGameDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.lastSeenUtc, lastSeenUtc) || other.lastSeenUtc == lastSeenUtc)&&(identical(other.configSnapshot, configSnapshot) || other.configSnapshot == configSnapshot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,pet,wallet,inventory,lastSeenUtc,configSnapshot);

@override
String toString() {
  return 'SaveGameDto(schemaVersion: $schemaVersion, pet: $pet, wallet: $wallet, inventory: $inventory, lastSeenUtc: $lastSeenUtc, configSnapshot: $configSnapshot)';
}


}

/// @nodoc
abstract mixin class $SaveGameDtoCopyWith<$Res>  {
  factory $SaveGameDtoCopyWith(SaveGameDto value, $Res Function(SaveGameDto) _then) = _$SaveGameDtoCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, PetDto pet, WalletDto wallet, InventoryDto inventory, String lastSeenUtc, GameConfigDto configSnapshot
});


$PetDtoCopyWith<$Res> get pet;$WalletDtoCopyWith<$Res> get wallet;$InventoryDtoCopyWith<$Res> get inventory;$GameConfigDtoCopyWith<$Res> get configSnapshot;

}
/// @nodoc
class _$SaveGameDtoCopyWithImpl<$Res>
    implements $SaveGameDtoCopyWith<$Res> {
  _$SaveGameDtoCopyWithImpl(this._self, this._then);

  final SaveGameDto _self;
  final $Res Function(SaveGameDto) _then;

/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? pet = null,Object? wallet = null,Object? inventory = null,Object? lastSeenUtc = null,Object? configSnapshot = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as PetDto,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletDto,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as InventoryDto,lastSeenUtc: null == lastSeenUtc ? _self.lastSeenUtc : lastSeenUtc // ignore: cast_nullable_to_non_nullable
as String,configSnapshot: null == configSnapshot ? _self.configSnapshot : configSnapshot // ignore: cast_nullable_to_non_nullable
as GameConfigDto,
  ));
}
/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDtoCopyWith<$Res> get pet {
  
  return $PetDtoCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletDtoCopyWith<$Res> get wallet {
  
  return $WalletDtoCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryDtoCopyWith<$Res> get inventory {
  
  return $InventoryDtoCopyWith<$Res>(_self.inventory, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigDtoCopyWith<$Res> get configSnapshot {
  
  return $GameConfigDtoCopyWith<$Res>(_self.configSnapshot, (value) {
    return _then(_self.copyWith(configSnapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaveGameDto].
extension SaveGameDtoPatterns on SaveGameDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveGameDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveGameDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveGameDto value)  $default,){
final _that = this;
switch (_that) {
case _SaveGameDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveGameDto value)?  $default,){
final _that = this;
switch (_that) {
case _SaveGameDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  PetDto pet,  WalletDto wallet,  InventoryDto inventory,  String lastSeenUtc,  GameConfigDto configSnapshot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveGameDto() when $default != null:
return $default(_that.schemaVersion,_that.pet,_that.wallet,_that.inventory,_that.lastSeenUtc,_that.configSnapshot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  PetDto pet,  WalletDto wallet,  InventoryDto inventory,  String lastSeenUtc,  GameConfigDto configSnapshot)  $default,) {final _that = this;
switch (_that) {
case _SaveGameDto():
return $default(_that.schemaVersion,_that.pet,_that.wallet,_that.inventory,_that.lastSeenUtc,_that.configSnapshot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  PetDto pet,  WalletDto wallet,  InventoryDto inventory,  String lastSeenUtc,  GameConfigDto configSnapshot)?  $default,) {final _that = this;
switch (_that) {
case _SaveGameDto() when $default != null:
return $default(_that.schemaVersion,_that.pet,_that.wallet,_that.inventory,_that.lastSeenUtc,_that.configSnapshot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveGameDto implements SaveGameDto {
  const _SaveGameDto({required this.schemaVersion, required this.pet, this.wallet = const WalletDto(), this.inventory = const InventoryDto(), required this.lastSeenUtc, required this.configSnapshot});
  factory _SaveGameDto.fromJson(Map<String, dynamic> json) => _$SaveGameDtoFromJson(json);

@override final  int schemaVersion;
@override final  PetDto pet;
@override@JsonKey() final  WalletDto wallet;
@override@JsonKey() final  InventoryDto inventory;
@override final  String lastSeenUtc;
// ISO 8601 UTC string
@override final  GameConfigDto configSnapshot;

/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveGameDtoCopyWith<_SaveGameDto> get copyWith => __$SaveGameDtoCopyWithImpl<_SaveGameDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveGameDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveGameDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.lastSeenUtc, lastSeenUtc) || other.lastSeenUtc == lastSeenUtc)&&(identical(other.configSnapshot, configSnapshot) || other.configSnapshot == configSnapshot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,pet,wallet,inventory,lastSeenUtc,configSnapshot);

@override
String toString() {
  return 'SaveGameDto(schemaVersion: $schemaVersion, pet: $pet, wallet: $wallet, inventory: $inventory, lastSeenUtc: $lastSeenUtc, configSnapshot: $configSnapshot)';
}


}

/// @nodoc
abstract mixin class _$SaveGameDtoCopyWith<$Res> implements $SaveGameDtoCopyWith<$Res> {
  factory _$SaveGameDtoCopyWith(_SaveGameDto value, $Res Function(_SaveGameDto) _then) = __$SaveGameDtoCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, PetDto pet, WalletDto wallet, InventoryDto inventory, String lastSeenUtc, GameConfigDto configSnapshot
});


@override $PetDtoCopyWith<$Res> get pet;@override $WalletDtoCopyWith<$Res> get wallet;@override $InventoryDtoCopyWith<$Res> get inventory;@override $GameConfigDtoCopyWith<$Res> get configSnapshot;

}
/// @nodoc
class __$SaveGameDtoCopyWithImpl<$Res>
    implements _$SaveGameDtoCopyWith<$Res> {
  __$SaveGameDtoCopyWithImpl(this._self, this._then);

  final _SaveGameDto _self;
  final $Res Function(_SaveGameDto) _then;

/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? pet = null,Object? wallet = null,Object? inventory = null,Object? lastSeenUtc = null,Object? configSnapshot = null,}) {
  return _then(_SaveGameDto(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as PetDto,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletDto,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as InventoryDto,lastSeenUtc: null == lastSeenUtc ? _self.lastSeenUtc : lastSeenUtc // ignore: cast_nullable_to_non_nullable
as String,configSnapshot: null == configSnapshot ? _self.configSnapshot : configSnapshot // ignore: cast_nullable_to_non_nullable
as GameConfigDto,
  ));
}

/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDtoCopyWith<$Res> get pet {
  
  return $PetDtoCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletDtoCopyWith<$Res> get wallet {
  
  return $WalletDtoCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryDtoCopyWith<$Res> get inventory {
  
  return $InventoryDtoCopyWith<$Res>(_self.inventory, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of SaveGameDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigDtoCopyWith<$Res> get configSnapshot {
  
  return $GameConfigDtoCopyWith<$Res>(_self.configSnapshot, (value) {
    return _then(_self.copyWith(configSnapshot: value));
  });
}
}

// dart format on
