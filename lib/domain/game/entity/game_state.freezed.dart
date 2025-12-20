// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameState {

 Pet get pet; Wallet get wallet; Inventory get inventory; GameConfig get configSnapshot; DateTime get lastSeenUtc; bool get isDebugPreviewEnabled;
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateCopyWith<GameState> get copyWith => _$GameStateCopyWithImpl<GameState>(this as GameState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.configSnapshot, configSnapshot) || other.configSnapshot == configSnapshot)&&(identical(other.lastSeenUtc, lastSeenUtc) || other.lastSeenUtc == lastSeenUtc)&&(identical(other.isDebugPreviewEnabled, isDebugPreviewEnabled) || other.isDebugPreviewEnabled == isDebugPreviewEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,pet,wallet,inventory,configSnapshot,lastSeenUtc,isDebugPreviewEnabled);

@override
String toString() {
  return 'GameState(pet: $pet, wallet: $wallet, inventory: $inventory, configSnapshot: $configSnapshot, lastSeenUtc: $lastSeenUtc, isDebugPreviewEnabled: $isDebugPreviewEnabled)';
}


}

/// @nodoc
abstract mixin class $GameStateCopyWith<$Res>  {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) _then) = _$GameStateCopyWithImpl;
@useResult
$Res call({
 Pet pet, Wallet wallet, Inventory inventory, GameConfig configSnapshot, DateTime lastSeenUtc, bool isDebugPreviewEnabled
});


$PetCopyWith<$Res> get pet;$WalletCopyWith<$Res> get wallet;$InventoryCopyWith<$Res> get inventory;$GameConfigCopyWith<$Res> get configSnapshot;

}
/// @nodoc
class _$GameStateCopyWithImpl<$Res>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._self, this._then);

  final GameState _self;
  final $Res Function(GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pet = null,Object? wallet = null,Object? inventory = null,Object? configSnapshot = null,Object? lastSeenUtc = null,Object? isDebugPreviewEnabled = null,}) {
  return _then(_self.copyWith(
pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as Pet,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as Inventory,configSnapshot: null == configSnapshot ? _self.configSnapshot : configSnapshot // ignore: cast_nullable_to_non_nullable
as GameConfig,lastSeenUtc: null == lastSeenUtc ? _self.lastSeenUtc : lastSeenUtc // ignore: cast_nullable_to_non_nullable
as DateTime,isDebugPreviewEnabled: null == isDebugPreviewEnabled ? _self.isDebugPreviewEnabled : isDebugPreviewEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get pet {
  
  return $PetCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletCopyWith<$Res> get wallet {
  
  return $WalletCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryCopyWith<$Res> get inventory {
  
  return $InventoryCopyWith<$Res>(_self.inventory, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res> get configSnapshot {
  
  return $GameConfigCopyWith<$Res>(_self.configSnapshot, (value) {
    return _then(_self.copyWith(configSnapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameState value)  $default,){
final _that = this;
switch (_that) {
case _GameState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameState value)?  $default,){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Pet pet,  Wallet wallet,  Inventory inventory,  GameConfig configSnapshot,  DateTime lastSeenUtc,  bool isDebugPreviewEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.pet,_that.wallet,_that.inventory,_that.configSnapshot,_that.lastSeenUtc,_that.isDebugPreviewEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Pet pet,  Wallet wallet,  Inventory inventory,  GameConfig configSnapshot,  DateTime lastSeenUtc,  bool isDebugPreviewEnabled)  $default,) {final _that = this;
switch (_that) {
case _GameState():
return $default(_that.pet,_that.wallet,_that.inventory,_that.configSnapshot,_that.lastSeenUtc,_that.isDebugPreviewEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Pet pet,  Wallet wallet,  Inventory inventory,  GameConfig configSnapshot,  DateTime lastSeenUtc,  bool isDebugPreviewEnabled)?  $default,) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.pet,_that.wallet,_that.inventory,_that.configSnapshot,_that.lastSeenUtc,_that.isDebugPreviewEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _GameState extends GameState {
  const _GameState({required this.pet, this.wallet = const Wallet(), this.inventory = const Inventory(), required this.configSnapshot, required this.lastSeenUtc, this.isDebugPreviewEnabled = false}): super._();
  

@override final  Pet pet;
@override@JsonKey() final  Wallet wallet;
@override@JsonKey() final  Inventory inventory;
@override final  GameConfig configSnapshot;
@override final  DateTime lastSeenUtc;
@override@JsonKey() final  bool isDebugPreviewEnabled;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateCopyWith<_GameState> get copyWith => __$GameStateCopyWithImpl<_GameState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameState&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.configSnapshot, configSnapshot) || other.configSnapshot == configSnapshot)&&(identical(other.lastSeenUtc, lastSeenUtc) || other.lastSeenUtc == lastSeenUtc)&&(identical(other.isDebugPreviewEnabled, isDebugPreviewEnabled) || other.isDebugPreviewEnabled == isDebugPreviewEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,pet,wallet,inventory,configSnapshot,lastSeenUtc,isDebugPreviewEnabled);

@override
String toString() {
  return 'GameState(pet: $pet, wallet: $wallet, inventory: $inventory, configSnapshot: $configSnapshot, lastSeenUtc: $lastSeenUtc, isDebugPreviewEnabled: $isDebugPreviewEnabled)';
}


}

/// @nodoc
abstract mixin class _$GameStateCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory _$GameStateCopyWith(_GameState value, $Res Function(_GameState) _then) = __$GameStateCopyWithImpl;
@override @useResult
$Res call({
 Pet pet, Wallet wallet, Inventory inventory, GameConfig configSnapshot, DateTime lastSeenUtc, bool isDebugPreviewEnabled
});


@override $PetCopyWith<$Res> get pet;@override $WalletCopyWith<$Res> get wallet;@override $InventoryCopyWith<$Res> get inventory;@override $GameConfigCopyWith<$Res> get configSnapshot;

}
/// @nodoc
class __$GameStateCopyWithImpl<$Res>
    implements _$GameStateCopyWith<$Res> {
  __$GameStateCopyWithImpl(this._self, this._then);

  final _GameState _self;
  final $Res Function(_GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pet = null,Object? wallet = null,Object? inventory = null,Object? configSnapshot = null,Object? lastSeenUtc = null,Object? isDebugPreviewEnabled = null,}) {
  return _then(_GameState(
pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as Pet,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as Inventory,configSnapshot: null == configSnapshot ? _self.configSnapshot : configSnapshot // ignore: cast_nullable_to_non_nullable
as GameConfig,lastSeenUtc: null == lastSeenUtc ? _self.lastSeenUtc : lastSeenUtc // ignore: cast_nullable_to_non_nullable
as DateTime,isDebugPreviewEnabled: null == isDebugPreviewEnabled ? _self.isDebugPreviewEnabled : isDebugPreviewEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get pet {
  
  return $PetCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletCopyWith<$Res> get wallet {
  
  return $WalletCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryCopyWith<$Res> get inventory {
  
  return $InventoryCopyWith<$Res>(_self.inventory, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res> get configSnapshot {
  
  return $GameConfigCopyWith<$Res>(_self.configSnapshot, (value) {
    return _then(_self.copyWith(configSnapshot: value));
  });
}
}

// dart format on
