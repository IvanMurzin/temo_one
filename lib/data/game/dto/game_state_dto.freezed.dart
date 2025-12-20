// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameStateDto {

 int get schemaVersion; PetDto get pet; WalletDto get wallet; InventoryDto get inventory; GameConfigDto? get configSnapshot; DateTime get lastSeenUtc; bool get isDebugPreviewEnabled;
/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateDtoCopyWith<GameStateDto> get copyWith => _$GameStateDtoCopyWithImpl<GameStateDto>(this as GameStateDto, _$identity);

  /// Serializes this GameStateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameStateDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.configSnapshot, configSnapshot) || other.configSnapshot == configSnapshot)&&(identical(other.lastSeenUtc, lastSeenUtc) || other.lastSeenUtc == lastSeenUtc)&&(identical(other.isDebugPreviewEnabled, isDebugPreviewEnabled) || other.isDebugPreviewEnabled == isDebugPreviewEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,pet,wallet,inventory,configSnapshot,lastSeenUtc,isDebugPreviewEnabled);

@override
String toString() {
  return 'GameStateDto(schemaVersion: $schemaVersion, pet: $pet, wallet: $wallet, inventory: $inventory, configSnapshot: $configSnapshot, lastSeenUtc: $lastSeenUtc, isDebugPreviewEnabled: $isDebugPreviewEnabled)';
}


}

/// @nodoc
abstract mixin class $GameStateDtoCopyWith<$Res>  {
  factory $GameStateDtoCopyWith(GameStateDto value, $Res Function(GameStateDto) _then) = _$GameStateDtoCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, PetDto pet, WalletDto wallet, InventoryDto inventory, GameConfigDto? configSnapshot, DateTime lastSeenUtc, bool isDebugPreviewEnabled
});


$PetDtoCopyWith<$Res> get pet;$WalletDtoCopyWith<$Res> get wallet;$InventoryDtoCopyWith<$Res> get inventory;$GameConfigDtoCopyWith<$Res>? get configSnapshot;

}
/// @nodoc
class _$GameStateDtoCopyWithImpl<$Res>
    implements $GameStateDtoCopyWith<$Res> {
  _$GameStateDtoCopyWithImpl(this._self, this._then);

  final GameStateDto _self;
  final $Res Function(GameStateDto) _then;

/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? pet = null,Object? wallet = null,Object? inventory = null,Object? configSnapshot = freezed,Object? lastSeenUtc = null,Object? isDebugPreviewEnabled = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as PetDto,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletDto,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as InventoryDto,configSnapshot: freezed == configSnapshot ? _self.configSnapshot : configSnapshot // ignore: cast_nullable_to_non_nullable
as GameConfigDto?,lastSeenUtc: null == lastSeenUtc ? _self.lastSeenUtc : lastSeenUtc // ignore: cast_nullable_to_non_nullable
as DateTime,isDebugPreviewEnabled: null == isDebugPreviewEnabled ? _self.isDebugPreviewEnabled : isDebugPreviewEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDtoCopyWith<$Res> get pet {
  
  return $PetDtoCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletDtoCopyWith<$Res> get wallet {
  
  return $WalletDtoCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryDtoCopyWith<$Res> get inventory {
  
  return $InventoryDtoCopyWith<$Res>(_self.inventory, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigDtoCopyWith<$Res>? get configSnapshot {
    if (_self.configSnapshot == null) {
    return null;
  }

  return $GameConfigDtoCopyWith<$Res>(_self.configSnapshot!, (value) {
    return _then(_self.copyWith(configSnapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameStateDto].
extension GameStateDtoPatterns on GameStateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameStateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameStateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameStateDto value)  $default,){
final _that = this;
switch (_that) {
case _GameStateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameStateDto value)?  $default,){
final _that = this;
switch (_that) {
case _GameStateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  PetDto pet,  WalletDto wallet,  InventoryDto inventory,  GameConfigDto? configSnapshot,  DateTime lastSeenUtc,  bool isDebugPreviewEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameStateDto() when $default != null:
return $default(_that.schemaVersion,_that.pet,_that.wallet,_that.inventory,_that.configSnapshot,_that.lastSeenUtc,_that.isDebugPreviewEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  PetDto pet,  WalletDto wallet,  InventoryDto inventory,  GameConfigDto? configSnapshot,  DateTime lastSeenUtc,  bool isDebugPreviewEnabled)  $default,) {final _that = this;
switch (_that) {
case _GameStateDto():
return $default(_that.schemaVersion,_that.pet,_that.wallet,_that.inventory,_that.configSnapshot,_that.lastSeenUtc,_that.isDebugPreviewEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  PetDto pet,  WalletDto wallet,  InventoryDto inventory,  GameConfigDto? configSnapshot,  DateTime lastSeenUtc,  bool isDebugPreviewEnabled)?  $default,) {final _that = this;
switch (_that) {
case _GameStateDto() when $default != null:
return $default(_that.schemaVersion,_that.pet,_that.wallet,_that.inventory,_that.configSnapshot,_that.lastSeenUtc,_that.isDebugPreviewEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameStateDto implements GameStateDto {
  const _GameStateDto({this.schemaVersion = 1, required this.pet, this.wallet = const WalletDto(), this.inventory = const InventoryDto(), this.configSnapshot, required this.lastSeenUtc, this.isDebugPreviewEnabled = false});
  factory _GameStateDto.fromJson(Map<String, dynamic> json) => _$GameStateDtoFromJson(json);

@override@JsonKey() final  int schemaVersion;
@override final  PetDto pet;
@override@JsonKey() final  WalletDto wallet;
@override@JsonKey() final  InventoryDto inventory;
@override final  GameConfigDto? configSnapshot;
@override final  DateTime lastSeenUtc;
@override@JsonKey() final  bool isDebugPreviewEnabled;

/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateDtoCopyWith<_GameStateDto> get copyWith => __$GameStateDtoCopyWithImpl<_GameStateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameStateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameStateDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.configSnapshot, configSnapshot) || other.configSnapshot == configSnapshot)&&(identical(other.lastSeenUtc, lastSeenUtc) || other.lastSeenUtc == lastSeenUtc)&&(identical(other.isDebugPreviewEnabled, isDebugPreviewEnabled) || other.isDebugPreviewEnabled == isDebugPreviewEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,pet,wallet,inventory,configSnapshot,lastSeenUtc,isDebugPreviewEnabled);

@override
String toString() {
  return 'GameStateDto(schemaVersion: $schemaVersion, pet: $pet, wallet: $wallet, inventory: $inventory, configSnapshot: $configSnapshot, lastSeenUtc: $lastSeenUtc, isDebugPreviewEnabled: $isDebugPreviewEnabled)';
}


}

/// @nodoc
abstract mixin class _$GameStateDtoCopyWith<$Res> implements $GameStateDtoCopyWith<$Res> {
  factory _$GameStateDtoCopyWith(_GameStateDto value, $Res Function(_GameStateDto) _then) = __$GameStateDtoCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, PetDto pet, WalletDto wallet, InventoryDto inventory, GameConfigDto? configSnapshot, DateTime lastSeenUtc, bool isDebugPreviewEnabled
});


@override $PetDtoCopyWith<$Res> get pet;@override $WalletDtoCopyWith<$Res> get wallet;@override $InventoryDtoCopyWith<$Res> get inventory;@override $GameConfigDtoCopyWith<$Res>? get configSnapshot;

}
/// @nodoc
class __$GameStateDtoCopyWithImpl<$Res>
    implements _$GameStateDtoCopyWith<$Res> {
  __$GameStateDtoCopyWithImpl(this._self, this._then);

  final _GameStateDto _self;
  final $Res Function(_GameStateDto) _then;

/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? pet = null,Object? wallet = null,Object? inventory = null,Object? configSnapshot = freezed,Object? lastSeenUtc = null,Object? isDebugPreviewEnabled = null,}) {
  return _then(_GameStateDto(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as PetDto,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletDto,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as InventoryDto,configSnapshot: freezed == configSnapshot ? _self.configSnapshot : configSnapshot // ignore: cast_nullable_to_non_nullable
as GameConfigDto?,lastSeenUtc: null == lastSeenUtc ? _self.lastSeenUtc : lastSeenUtc // ignore: cast_nullable_to_non_nullable
as DateTime,isDebugPreviewEnabled: null == isDebugPreviewEnabled ? _self.isDebugPreviewEnabled : isDebugPreviewEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetDtoCopyWith<$Res> get pet {
  
  return $PetDtoCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletDtoCopyWith<$Res> get wallet {
  
  return $WalletDtoCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryDtoCopyWith<$Res> get inventory {
  
  return $InventoryDtoCopyWith<$Res>(_self.inventory, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of GameStateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigDtoCopyWith<$Res>? get configSnapshot {
    if (_self.configSnapshot == null) {
    return null;
  }

  return $GameConfigDtoCopyWith<$Res>(_self.configSnapshot!, (value) {
    return _then(_self.copyWith(configSnapshot: value));
  });
}
}

// dart format on
