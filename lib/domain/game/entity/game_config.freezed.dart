// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameConfig {

 DecayConfig get decay; ThresholdsConfig get thresholds; LimitsConfig get limits; RewardsConfig get rewards; ShopConfig get shop;
/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameConfigCopyWith<GameConfig> get copyWith => _$GameConfigCopyWithImpl<GameConfig>(this as GameConfig, _$identity);

  /// Serializes this GameConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameConfig&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop);

@override
String toString() {
  return 'GameConfig(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop)';
}


}

/// @nodoc
abstract mixin class $GameConfigCopyWith<$Res>  {
  factory $GameConfigCopyWith(GameConfig value, $Res Function(GameConfig) _then) = _$GameConfigCopyWithImpl;
@useResult
$Res call({
 DecayConfig decay, ThresholdsConfig thresholds, LimitsConfig limits, RewardsConfig rewards, ShopConfig shop
});


$DecayConfigCopyWith<$Res> get decay;$ThresholdsConfigCopyWith<$Res> get thresholds;$LimitsConfigCopyWith<$Res> get limits;$RewardsConfigCopyWith<$Res> get rewards;$ShopConfigCopyWith<$Res> get shop;

}
/// @nodoc
class _$GameConfigCopyWithImpl<$Res>
    implements $GameConfigCopyWith<$Res> {
  _$GameConfigCopyWithImpl(this._self, this._then);

  final GameConfig _self;
  final $Res Function(GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,}) {
  return _then(_self.copyWith(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfig,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfig,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfig,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfig,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfig,
  ));
}
/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DecayConfigCopyWith<$Res> get decay {
  
  return $DecayConfigCopyWith<$Res>(_self.decay, (value) {
    return _then(_self.copyWith(decay: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThresholdsConfigCopyWith<$Res> get thresholds {
  
  return $ThresholdsConfigCopyWith<$Res>(_self.thresholds, (value) {
    return _then(_self.copyWith(thresholds: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LimitsConfigCopyWith<$Res> get limits {
  
  return $LimitsConfigCopyWith<$Res>(_self.limits, (value) {
    return _then(_self.copyWith(limits: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardsConfigCopyWith<$Res> get rewards {
  
  return $RewardsConfigCopyWith<$Res>(_self.rewards, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShopConfigCopyWith<$Res> get shop {
  
  return $ShopConfigCopyWith<$Res>(_self.shop, (value) {
    return _then(_self.copyWith(shop: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameConfig].
extension GameConfigPatterns on GameConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameConfig value)  $default,){
final _that = this;
switch (_that) {
case _GameConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameConfig value)?  $default,){
final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DecayConfig decay,  ThresholdsConfig thresholds,  LimitsConfig limits,  RewardsConfig rewards,  ShopConfig shop)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DecayConfig decay,  ThresholdsConfig thresholds,  LimitsConfig limits,  RewardsConfig rewards,  ShopConfig shop)  $default,) {final _that = this;
switch (_that) {
case _GameConfig():
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DecayConfig decay,  ThresholdsConfig thresholds,  LimitsConfig limits,  RewardsConfig rewards,  ShopConfig shop)?  $default,) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameConfig extends GameConfig {
  const _GameConfig({required this.decay, required this.thresholds, required this.limits, required this.rewards, required this.shop}): super._();
  factory _GameConfig.fromJson(Map<String, dynamic> json) => _$GameConfigFromJson(json);

@override final  DecayConfig decay;
@override final  ThresholdsConfig thresholds;
@override final  LimitsConfig limits;
@override final  RewardsConfig rewards;
@override final  ShopConfig shop;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameConfigCopyWith<_GameConfig> get copyWith => __$GameConfigCopyWithImpl<_GameConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameConfig&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop);

@override
String toString() {
  return 'GameConfig(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop)';
}


}

/// @nodoc
abstract mixin class _$GameConfigCopyWith<$Res> implements $GameConfigCopyWith<$Res> {
  factory _$GameConfigCopyWith(_GameConfig value, $Res Function(_GameConfig) _then) = __$GameConfigCopyWithImpl;
@override @useResult
$Res call({
 DecayConfig decay, ThresholdsConfig thresholds, LimitsConfig limits, RewardsConfig rewards, ShopConfig shop
});


@override $DecayConfigCopyWith<$Res> get decay;@override $ThresholdsConfigCopyWith<$Res> get thresholds;@override $LimitsConfigCopyWith<$Res> get limits;@override $RewardsConfigCopyWith<$Res> get rewards;@override $ShopConfigCopyWith<$Res> get shop;

}
/// @nodoc
class __$GameConfigCopyWithImpl<$Res>
    implements _$GameConfigCopyWith<$Res> {
  __$GameConfigCopyWithImpl(this._self, this._then);

  final _GameConfig _self;
  final $Res Function(_GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,}) {
  return _then(_GameConfig(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfig,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfig,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfig,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfig,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfig,
  ));
}

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DecayConfigCopyWith<$Res> get decay {
  
  return $DecayConfigCopyWith<$Res>(_self.decay, (value) {
    return _then(_self.copyWith(decay: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThresholdsConfigCopyWith<$Res> get thresholds {
  
  return $ThresholdsConfigCopyWith<$Res>(_self.thresholds, (value) {
    return _then(_self.copyWith(thresholds: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LimitsConfigCopyWith<$Res> get limits {
  
  return $LimitsConfigCopyWith<$Res>(_self.limits, (value) {
    return _then(_self.copyWith(limits: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardsConfigCopyWith<$Res> get rewards {
  
  return $RewardsConfigCopyWith<$Res>(_self.rewards, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShopConfigCopyWith<$Res> get shop {
  
  return $ShopConfigCopyWith<$Res>(_self.shop, (value) {
    return _then(_self.copyWith(shop: value));
  });
}
}


/// @nodoc
mixin _$DecayConfig {

 double get hungerPerHour; double get dirtinessPerHour; double get sleepinessPerHour; double get happinessPerHour; double get energyPerHour;
/// Create a copy of DecayConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecayConfigCopyWith<DecayConfig> get copyWith => _$DecayConfigCopyWithImpl<DecayConfig>(this as DecayConfig, _$identity);

  /// Serializes this DecayConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecayConfig&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.sleepinessPerHour, sleepinessPerHour) || other.sleepinessPerHour == sleepinessPerHour)&&(identical(other.happinessPerHour, happinessPerHour) || other.happinessPerHour == happinessPerHour)&&(identical(other.energyPerHour, energyPerHour) || other.energyPerHour == energyPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,sleepinessPerHour,happinessPerHour,energyPerHour);

@override
String toString() {
  return 'DecayConfig(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, sleepinessPerHour: $sleepinessPerHour, happinessPerHour: $happinessPerHour, energyPerHour: $energyPerHour)';
}


}

/// @nodoc
abstract mixin class $DecayConfigCopyWith<$Res>  {
  factory $DecayConfigCopyWith(DecayConfig value, $Res Function(DecayConfig) _then) = _$DecayConfigCopyWithImpl;
@useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double sleepinessPerHour, double happinessPerHour, double energyPerHour
});




}
/// @nodoc
class _$DecayConfigCopyWithImpl<$Res>
    implements $DecayConfigCopyWith<$Res> {
  _$DecayConfigCopyWithImpl(this._self, this._then);

  final DecayConfig _self;
  final $Res Function(DecayConfig) _then;

/// Create a copy of DecayConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hungerPerHour = null,Object? dirtinessPerHour = null,Object? sleepinessPerHour = null,Object? happinessPerHour = null,Object? energyPerHour = null,}) {
  return _then(_self.copyWith(
hungerPerHour: null == hungerPerHour ? _self.hungerPerHour : hungerPerHour // ignore: cast_nullable_to_non_nullable
as double,dirtinessPerHour: null == dirtinessPerHour ? _self.dirtinessPerHour : dirtinessPerHour // ignore: cast_nullable_to_non_nullable
as double,sleepinessPerHour: null == sleepinessPerHour ? _self.sleepinessPerHour : sleepinessPerHour // ignore: cast_nullable_to_non_nullable
as double,happinessPerHour: null == happinessPerHour ? _self.happinessPerHour : happinessPerHour // ignore: cast_nullable_to_non_nullable
as double,energyPerHour: null == energyPerHour ? _self.energyPerHour : energyPerHour // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DecayConfig].
extension DecayConfigPatterns on DecayConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DecayConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DecayConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DecayConfig value)  $default,){
final _that = this;
switch (_that) {
case _DecayConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DecayConfig value)?  $default,){
final _that = this;
switch (_that) {
case _DecayConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hungerPerHour,  double dirtinessPerHour,  double sleepinessPerHour,  double happinessPerHour,  double energyPerHour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DecayConfig() when $default != null:
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.sleepinessPerHour,_that.happinessPerHour,_that.energyPerHour);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hungerPerHour,  double dirtinessPerHour,  double sleepinessPerHour,  double happinessPerHour,  double energyPerHour)  $default,) {final _that = this;
switch (_that) {
case _DecayConfig():
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.sleepinessPerHour,_that.happinessPerHour,_that.energyPerHour);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hungerPerHour,  double dirtinessPerHour,  double sleepinessPerHour,  double happinessPerHour,  double energyPerHour)?  $default,) {final _that = this;
switch (_that) {
case _DecayConfig() when $default != null:
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.sleepinessPerHour,_that.happinessPerHour,_that.energyPerHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DecayConfig implements DecayConfig {
  const _DecayConfig({this.hungerPerHour = 5.0, this.dirtinessPerHour = 3.0, this.sleepinessPerHour = 4.0, this.happinessPerHour = 2.0, this.energyPerHour = 3.0});
  factory _DecayConfig.fromJson(Map<String, dynamic> json) => _$DecayConfigFromJson(json);

@override@JsonKey() final  double hungerPerHour;
@override@JsonKey() final  double dirtinessPerHour;
@override@JsonKey() final  double sleepinessPerHour;
@override@JsonKey() final  double happinessPerHour;
@override@JsonKey() final  double energyPerHour;

/// Create a copy of DecayConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DecayConfigCopyWith<_DecayConfig> get copyWith => __$DecayConfigCopyWithImpl<_DecayConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DecayConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DecayConfig&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.sleepinessPerHour, sleepinessPerHour) || other.sleepinessPerHour == sleepinessPerHour)&&(identical(other.happinessPerHour, happinessPerHour) || other.happinessPerHour == happinessPerHour)&&(identical(other.energyPerHour, energyPerHour) || other.energyPerHour == energyPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,sleepinessPerHour,happinessPerHour,energyPerHour);

@override
String toString() {
  return 'DecayConfig(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, sleepinessPerHour: $sleepinessPerHour, happinessPerHour: $happinessPerHour, energyPerHour: $energyPerHour)';
}


}

/// @nodoc
abstract mixin class _$DecayConfigCopyWith<$Res> implements $DecayConfigCopyWith<$Res> {
  factory _$DecayConfigCopyWith(_DecayConfig value, $Res Function(_DecayConfig) _then) = __$DecayConfigCopyWithImpl;
@override @useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double sleepinessPerHour, double happinessPerHour, double energyPerHour
});




}
/// @nodoc
class __$DecayConfigCopyWithImpl<$Res>
    implements _$DecayConfigCopyWith<$Res> {
  __$DecayConfigCopyWithImpl(this._self, this._then);

  final _DecayConfig _self;
  final $Res Function(_DecayConfig) _then;

/// Create a copy of DecayConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hungerPerHour = null,Object? dirtinessPerHour = null,Object? sleepinessPerHour = null,Object? happinessPerHour = null,Object? energyPerHour = null,}) {
  return _then(_DecayConfig(
hungerPerHour: null == hungerPerHour ? _self.hungerPerHour : hungerPerHour // ignore: cast_nullable_to_non_nullable
as double,dirtinessPerHour: null == dirtinessPerHour ? _self.dirtinessPerHour : dirtinessPerHour // ignore: cast_nullable_to_non_nullable
as double,sleepinessPerHour: null == sleepinessPerHour ? _self.sleepinessPerHour : sleepinessPerHour // ignore: cast_nullable_to_non_nullable
as double,happinessPerHour: null == happinessPerHour ? _self.happinessPerHour : happinessPerHour // ignore: cast_nullable_to_non_nullable
as double,energyPerHour: null == energyPerHour ? _self.energyPerHour : energyPerHour // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ThresholdsConfig {

 int get isHungry; int get isDirty; int get isSleepy; int get dirtinessRenderStart; int get hungerRenderStart; int get sleepinessRenderStart;
/// Create a copy of ThresholdsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThresholdsConfigCopyWith<ThresholdsConfig> get copyWith => _$ThresholdsConfigCopyWithImpl<ThresholdsConfig>(this as ThresholdsConfig, _$identity);

  /// Serializes this ThresholdsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThresholdsConfig&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isSleepy, isSleepy) || other.isSleepy == isSleepy)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.sleepinessRenderStart, sleepinessRenderStart) || other.sleepinessRenderStart == sleepinessRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isSleepy,dirtinessRenderStart,hungerRenderStart,sleepinessRenderStart);

@override
String toString() {
  return 'ThresholdsConfig(isHungry: $isHungry, isDirty: $isDirty, isSleepy: $isSleepy, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, sleepinessRenderStart: $sleepinessRenderStart)';
}


}

/// @nodoc
abstract mixin class $ThresholdsConfigCopyWith<$Res>  {
  factory $ThresholdsConfigCopyWith(ThresholdsConfig value, $Res Function(ThresholdsConfig) _then) = _$ThresholdsConfigCopyWithImpl;
@useResult
$Res call({
 int isHungry, int isDirty, int isSleepy, int dirtinessRenderStart, int hungerRenderStart, int sleepinessRenderStart
});




}
/// @nodoc
class _$ThresholdsConfigCopyWithImpl<$Res>
    implements $ThresholdsConfigCopyWith<$Res> {
  _$ThresholdsConfigCopyWithImpl(this._self, this._then);

  final ThresholdsConfig _self;
  final $Res Function(ThresholdsConfig) _then;

/// Create a copy of ThresholdsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isHungry = null,Object? isDirty = null,Object? isSleepy = null,Object? dirtinessRenderStart = null,Object? hungerRenderStart = null,Object? sleepinessRenderStart = null,}) {
  return _then(_self.copyWith(
isHungry: null == isHungry ? _self.isHungry : isHungry // ignore: cast_nullable_to_non_nullable
as int,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as int,isSleepy: null == isSleepy ? _self.isSleepy : isSleepy // ignore: cast_nullable_to_non_nullable
as int,dirtinessRenderStart: null == dirtinessRenderStart ? _self.dirtinessRenderStart : dirtinessRenderStart // ignore: cast_nullable_to_non_nullable
as int,hungerRenderStart: null == hungerRenderStart ? _self.hungerRenderStart : hungerRenderStart // ignore: cast_nullable_to_non_nullable
as int,sleepinessRenderStart: null == sleepinessRenderStart ? _self.sleepinessRenderStart : sleepinessRenderStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ThresholdsConfig].
extension ThresholdsConfigPatterns on ThresholdsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThresholdsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThresholdsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThresholdsConfig value)  $default,){
final _that = this;
switch (_that) {
case _ThresholdsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThresholdsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ThresholdsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int isHungry,  int isDirty,  int isSleepy,  int dirtinessRenderStart,  int hungerRenderStart,  int sleepinessRenderStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThresholdsConfig() when $default != null:
return $default(_that.isHungry,_that.isDirty,_that.isSleepy,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.sleepinessRenderStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int isHungry,  int isDirty,  int isSleepy,  int dirtinessRenderStart,  int hungerRenderStart,  int sleepinessRenderStart)  $default,) {final _that = this;
switch (_that) {
case _ThresholdsConfig():
return $default(_that.isHungry,_that.isDirty,_that.isSleepy,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.sleepinessRenderStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int isHungry,  int isDirty,  int isSleepy,  int dirtinessRenderStart,  int hungerRenderStart,  int sleepinessRenderStart)?  $default,) {final _that = this;
switch (_that) {
case _ThresholdsConfig() when $default != null:
return $default(_that.isHungry,_that.isDirty,_that.isSleepy,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.sleepinessRenderStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThresholdsConfig implements ThresholdsConfig {
  const _ThresholdsConfig({this.isHungry = 60, this.isDirty = 60, this.isSleepy = 60, this.dirtinessRenderStart = 35, this.hungerRenderStart = 55, this.sleepinessRenderStart = 60});
  factory _ThresholdsConfig.fromJson(Map<String, dynamic> json) => _$ThresholdsConfigFromJson(json);

@override@JsonKey() final  int isHungry;
@override@JsonKey() final  int isDirty;
@override@JsonKey() final  int isSleepy;
@override@JsonKey() final  int dirtinessRenderStart;
@override@JsonKey() final  int hungerRenderStart;
@override@JsonKey() final  int sleepinessRenderStart;

/// Create a copy of ThresholdsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThresholdsConfigCopyWith<_ThresholdsConfig> get copyWith => __$ThresholdsConfigCopyWithImpl<_ThresholdsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ThresholdsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThresholdsConfig&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isSleepy, isSleepy) || other.isSleepy == isSleepy)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.sleepinessRenderStart, sleepinessRenderStart) || other.sleepinessRenderStart == sleepinessRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isSleepy,dirtinessRenderStart,hungerRenderStart,sleepinessRenderStart);

@override
String toString() {
  return 'ThresholdsConfig(isHungry: $isHungry, isDirty: $isDirty, isSleepy: $isSleepy, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, sleepinessRenderStart: $sleepinessRenderStart)';
}


}

/// @nodoc
abstract mixin class _$ThresholdsConfigCopyWith<$Res> implements $ThresholdsConfigCopyWith<$Res> {
  factory _$ThresholdsConfigCopyWith(_ThresholdsConfig value, $Res Function(_ThresholdsConfig) _then) = __$ThresholdsConfigCopyWithImpl;
@override @useResult
$Res call({
 int isHungry, int isDirty, int isSleepy, int dirtinessRenderStart, int hungerRenderStart, int sleepinessRenderStart
});




}
/// @nodoc
class __$ThresholdsConfigCopyWithImpl<$Res>
    implements _$ThresholdsConfigCopyWith<$Res> {
  __$ThresholdsConfigCopyWithImpl(this._self, this._then);

  final _ThresholdsConfig _self;
  final $Res Function(_ThresholdsConfig) _then;

/// Create a copy of ThresholdsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isHungry = null,Object? isDirty = null,Object? isSleepy = null,Object? dirtinessRenderStart = null,Object? hungerRenderStart = null,Object? sleepinessRenderStart = null,}) {
  return _then(_ThresholdsConfig(
isHungry: null == isHungry ? _self.isHungry : isHungry // ignore: cast_nullable_to_non_nullable
as int,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as int,isSleepy: null == isSleepy ? _self.isSleepy : isSleepy // ignore: cast_nullable_to_non_nullable
as int,dirtinessRenderStart: null == dirtinessRenderStart ? _self.dirtinessRenderStart : dirtinessRenderStart // ignore: cast_nullable_to_non_nullable
as int,hungerRenderStart: null == hungerRenderStart ? _self.hungerRenderStart : hungerRenderStart // ignore: cast_nullable_to_non_nullable
as int,sleepinessRenderStart: null == sleepinessRenderStart ? _self.sleepinessRenderStart : sleepinessRenderStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LimitsConfig {

 int get min; int get max; int get defaultHappiness; int get defaultEnergy; int get maxProgressHours;
/// Create a copy of LimitsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LimitsConfigCopyWith<LimitsConfig> get copyWith => _$LimitsConfigCopyWithImpl<LimitsConfig>(this as LimitsConfig, _$identity);

  /// Serializes this LimitsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LimitsConfig&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.defaultHappiness, defaultHappiness) || other.defaultHappiness == defaultHappiness)&&(identical(other.defaultEnergy, defaultEnergy) || other.defaultEnergy == defaultEnergy)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,defaultHappiness,defaultEnergy,maxProgressHours);

@override
String toString() {
  return 'LimitsConfig(min: $min, max: $max, defaultHappiness: $defaultHappiness, defaultEnergy: $defaultEnergy, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class $LimitsConfigCopyWith<$Res>  {
  factory $LimitsConfigCopyWith(LimitsConfig value, $Res Function(LimitsConfig) _then) = _$LimitsConfigCopyWithImpl;
@useResult
$Res call({
 int min, int max, int defaultHappiness, int defaultEnergy, int maxProgressHours
});




}
/// @nodoc
class _$LimitsConfigCopyWithImpl<$Res>
    implements $LimitsConfigCopyWith<$Res> {
  _$LimitsConfigCopyWithImpl(this._self, this._then);

  final LimitsConfig _self;
  final $Res Function(LimitsConfig) _then;

/// Create a copy of LimitsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? min = null,Object? max = null,Object? defaultHappiness = null,Object? defaultEnergy = null,Object? maxProgressHours = null,}) {
  return _then(_self.copyWith(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,defaultHappiness: null == defaultHappiness ? _self.defaultHappiness : defaultHappiness // ignore: cast_nullable_to_non_nullable
as int,defaultEnergy: null == defaultEnergy ? _self.defaultEnergy : defaultEnergy // ignore: cast_nullable_to_non_nullable
as int,maxProgressHours: null == maxProgressHours ? _self.maxProgressHours : maxProgressHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LimitsConfig].
extension LimitsConfigPatterns on LimitsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LimitsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LimitsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LimitsConfig value)  $default,){
final _that = this;
switch (_that) {
case _LimitsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LimitsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _LimitsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int min,  int max,  int defaultHappiness,  int defaultEnergy,  int maxProgressHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LimitsConfig() when $default != null:
return $default(_that.min,_that.max,_that.defaultHappiness,_that.defaultEnergy,_that.maxProgressHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int min,  int max,  int defaultHappiness,  int defaultEnergy,  int maxProgressHours)  $default,) {final _that = this;
switch (_that) {
case _LimitsConfig():
return $default(_that.min,_that.max,_that.defaultHappiness,_that.defaultEnergy,_that.maxProgressHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int min,  int max,  int defaultHappiness,  int defaultEnergy,  int maxProgressHours)?  $default,) {final _that = this;
switch (_that) {
case _LimitsConfig() when $default != null:
return $default(_that.min,_that.max,_that.defaultHappiness,_that.defaultEnergy,_that.maxProgressHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LimitsConfig implements LimitsConfig {
  const _LimitsConfig({this.min = 0, this.max = 100, this.defaultHappiness = 80, this.defaultEnergy = 80, this.maxProgressHours = 24});
  factory _LimitsConfig.fromJson(Map<String, dynamic> json) => _$LimitsConfigFromJson(json);

@override@JsonKey() final  int min;
@override@JsonKey() final  int max;
@override@JsonKey() final  int defaultHappiness;
@override@JsonKey() final  int defaultEnergy;
@override@JsonKey() final  int maxProgressHours;

/// Create a copy of LimitsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LimitsConfigCopyWith<_LimitsConfig> get copyWith => __$LimitsConfigCopyWithImpl<_LimitsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LimitsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LimitsConfig&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.defaultHappiness, defaultHappiness) || other.defaultHappiness == defaultHappiness)&&(identical(other.defaultEnergy, defaultEnergy) || other.defaultEnergy == defaultEnergy)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,defaultHappiness,defaultEnergy,maxProgressHours);

@override
String toString() {
  return 'LimitsConfig(min: $min, max: $max, defaultHappiness: $defaultHappiness, defaultEnergy: $defaultEnergy, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class _$LimitsConfigCopyWith<$Res> implements $LimitsConfigCopyWith<$Res> {
  factory _$LimitsConfigCopyWith(_LimitsConfig value, $Res Function(_LimitsConfig) _then) = __$LimitsConfigCopyWithImpl;
@override @useResult
$Res call({
 int min, int max, int defaultHappiness, int defaultEnergy, int maxProgressHours
});




}
/// @nodoc
class __$LimitsConfigCopyWithImpl<$Res>
    implements _$LimitsConfigCopyWith<$Res> {
  __$LimitsConfigCopyWithImpl(this._self, this._then);

  final _LimitsConfig _self;
  final $Res Function(_LimitsConfig) _then;

/// Create a copy of LimitsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,Object? defaultHappiness = null,Object? defaultEnergy = null,Object? maxProgressHours = null,}) {
  return _then(_LimitsConfig(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,defaultHappiness: null == defaultHappiness ? _self.defaultHappiness : defaultHappiness // ignore: cast_nullable_to_non_nullable
as int,defaultEnergy: null == defaultEnergy ? _self.defaultEnergy : defaultEnergy // ignore: cast_nullable_to_non_nullable
as int,maxProgressHours: null == maxProgressHours ? _self.maxProgressHours : maxProgressHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RewardsConfig {

 int get minigameBase; int get rewardedAdBase;
/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsConfigCopyWith<RewardsConfig> get copyWith => _$RewardsConfigCopyWithImpl<RewardsConfig>(this as RewardsConfig, _$identity);

  /// Serializes this RewardsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsConfig&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase);

@override
String toString() {
  return 'RewardsConfig(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase)';
}


}

/// @nodoc
abstract mixin class $RewardsConfigCopyWith<$Res>  {
  factory $RewardsConfigCopyWith(RewardsConfig value, $Res Function(RewardsConfig) _then) = _$RewardsConfigCopyWithImpl;
@useResult
$Res call({
 int minigameBase, int rewardedAdBase
});




}
/// @nodoc
class _$RewardsConfigCopyWithImpl<$Res>
    implements $RewardsConfigCopyWith<$Res> {
  _$RewardsConfigCopyWithImpl(this._self, this._then);

  final RewardsConfig _self;
  final $Res Function(RewardsConfig) _then;

/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,}) {
  return _then(_self.copyWith(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardsConfig].
extension RewardsConfigPatterns on RewardsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardsConfig value)  $default,){
final _that = this;
switch (_that) {
case _RewardsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _RewardsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsConfig() when $default != null:
return $default(_that.minigameBase,_that.rewardedAdBase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase)  $default,) {final _that = this;
switch (_that) {
case _RewardsConfig():
return $default(_that.minigameBase,_that.rewardedAdBase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minigameBase,  int rewardedAdBase)?  $default,) {final _that = this;
switch (_that) {
case _RewardsConfig() when $default != null:
return $default(_that.minigameBase,_that.rewardedAdBase);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardsConfig implements RewardsConfig {
  const _RewardsConfig({this.minigameBase = 10, this.rewardedAdBase = 25});
  factory _RewardsConfig.fromJson(Map<String, dynamic> json) => _$RewardsConfigFromJson(json);

@override@JsonKey() final  int minigameBase;
@override@JsonKey() final  int rewardedAdBase;

/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardsConfigCopyWith<_RewardsConfig> get copyWith => __$RewardsConfigCopyWithImpl<_RewardsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsConfig&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase);

@override
String toString() {
  return 'RewardsConfig(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase)';
}


}

/// @nodoc
abstract mixin class _$RewardsConfigCopyWith<$Res> implements $RewardsConfigCopyWith<$Res> {
  factory _$RewardsConfigCopyWith(_RewardsConfig value, $Res Function(_RewardsConfig) _then) = __$RewardsConfigCopyWithImpl;
@override @useResult
$Res call({
 int minigameBase, int rewardedAdBase
});




}
/// @nodoc
class __$RewardsConfigCopyWithImpl<$Res>
    implements _$RewardsConfigCopyWith<$Res> {
  __$RewardsConfigCopyWithImpl(this._self, this._then);

  final _RewardsConfig _self;
  final $Res Function(_RewardsConfig) _then;

/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,}) {
  return _then(_RewardsConfig(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ShopConfig {

 Map<String, int> get accessoryPrices;
/// Create a copy of ShopConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopConfigCopyWith<ShopConfig> get copyWith => _$ShopConfigCopyWithImpl<ShopConfig>(this as ShopConfig, _$identity);

  /// Serializes this ShopConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopConfig&&const DeepCollectionEquality().equals(other.accessoryPrices, accessoryPrices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(accessoryPrices));

@override
String toString() {
  return 'ShopConfig(accessoryPrices: $accessoryPrices)';
}


}

/// @nodoc
abstract mixin class $ShopConfigCopyWith<$Res>  {
  factory $ShopConfigCopyWith(ShopConfig value, $Res Function(ShopConfig) _then) = _$ShopConfigCopyWithImpl;
@useResult
$Res call({
 Map<String, int> accessoryPrices
});




}
/// @nodoc
class _$ShopConfigCopyWithImpl<$Res>
    implements $ShopConfigCopyWith<$Res> {
  _$ShopConfigCopyWithImpl(this._self, this._then);

  final ShopConfig _self;
  final $Res Function(ShopConfig) _then;

/// Create a copy of ShopConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessoryPrices = null,}) {
  return _then(_self.copyWith(
accessoryPrices: null == accessoryPrices ? _self.accessoryPrices : accessoryPrices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopConfig].
extension ShopConfigPatterns on ShopConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopConfig value)  $default,){
final _that = this;
switch (_that) {
case _ShopConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ShopConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, int> accessoryPrices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopConfig() when $default != null:
return $default(_that.accessoryPrices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, int> accessoryPrices)  $default,) {final _that = this;
switch (_that) {
case _ShopConfig():
return $default(_that.accessoryPrices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, int> accessoryPrices)?  $default,) {final _that = this;
switch (_that) {
case _ShopConfig() when $default != null:
return $default(_that.accessoryPrices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopConfig implements ShopConfig {
  const _ShopConfig({final  Map<String, int> accessoryPrices = const {}}): _accessoryPrices = accessoryPrices;
  factory _ShopConfig.fromJson(Map<String, dynamic> json) => _$ShopConfigFromJson(json);

 final  Map<String, int> _accessoryPrices;
@override@JsonKey() Map<String, int> get accessoryPrices {
  if (_accessoryPrices is EqualUnmodifiableMapView) return _accessoryPrices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_accessoryPrices);
}


/// Create a copy of ShopConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopConfigCopyWith<_ShopConfig> get copyWith => __$ShopConfigCopyWithImpl<_ShopConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopConfig&&const DeepCollectionEquality().equals(other._accessoryPrices, _accessoryPrices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_accessoryPrices));

@override
String toString() {
  return 'ShopConfig(accessoryPrices: $accessoryPrices)';
}


}

/// @nodoc
abstract mixin class _$ShopConfigCopyWith<$Res> implements $ShopConfigCopyWith<$Res> {
  factory _$ShopConfigCopyWith(_ShopConfig value, $Res Function(_ShopConfig) _then) = __$ShopConfigCopyWithImpl;
@override @useResult
$Res call({
 Map<String, int> accessoryPrices
});




}
/// @nodoc
class __$ShopConfigCopyWithImpl<$Res>
    implements _$ShopConfigCopyWith<$Res> {
  __$ShopConfigCopyWithImpl(this._self, this._then);

  final _ShopConfig _self;
  final $Res Function(_ShopConfig) _then;

/// Create a copy of ShopConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessoryPrices = null,}) {
  return _then(_ShopConfig(
accessoryPrices: null == accessoryPrices ? _self._accessoryPrices : accessoryPrices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
