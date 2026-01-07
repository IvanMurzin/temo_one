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

 DecayConfig get decay; ThresholdsConfig get thresholds; LimitsConfig get limits; RewardsConfig get rewards; ShopConfig get shop; ActionsConfig get actions;
/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameConfigCopyWith<GameConfig> get copyWith => _$GameConfigCopyWithImpl<GameConfig>(this as GameConfig, _$identity);

  /// Serializes this GameConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameConfig&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop)&&(identical(other.actions, actions) || other.actions == actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop,actions);

@override
String toString() {
  return 'GameConfig(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop, actions: $actions)';
}


}

/// @nodoc
abstract mixin class $GameConfigCopyWith<$Res>  {
  factory $GameConfigCopyWith(GameConfig value, $Res Function(GameConfig) _then) = _$GameConfigCopyWithImpl;
@useResult
$Res call({
 DecayConfig decay, ThresholdsConfig thresholds, LimitsConfig limits, RewardsConfig rewards, ShopConfig shop, ActionsConfig actions
});


$DecayConfigCopyWith<$Res> get decay;$ThresholdsConfigCopyWith<$Res> get thresholds;$LimitsConfigCopyWith<$Res> get limits;$RewardsConfigCopyWith<$Res> get rewards;$ShopConfigCopyWith<$Res> get shop;$ActionsConfigCopyWith<$Res> get actions;

}
/// @nodoc
class _$GameConfigCopyWithImpl<$Res>
    implements $GameConfigCopyWith<$Res> {
  _$GameConfigCopyWithImpl(this._self, this._then);

  final GameConfig _self;
  final $Res Function(GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,Object? actions = null,}) {
  return _then(_self.copyWith(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfig,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfig,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfig,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfig,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfig,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as ActionsConfig,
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
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionsConfigCopyWith<$Res> get actions {
  
  return $ActionsConfigCopyWith<$Res>(_self.actions, (value) {
    return _then(_self.copyWith(actions: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DecayConfig decay,  ThresholdsConfig thresholds,  LimitsConfig limits,  RewardsConfig rewards,  ShopConfig shop,  ActionsConfig actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop,_that.actions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DecayConfig decay,  ThresholdsConfig thresholds,  LimitsConfig limits,  RewardsConfig rewards,  ShopConfig shop,  ActionsConfig actions)  $default,) {final _that = this;
switch (_that) {
case _GameConfig():
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop,_that.actions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DecayConfig decay,  ThresholdsConfig thresholds,  LimitsConfig limits,  RewardsConfig rewards,  ShopConfig shop,  ActionsConfig actions)?  $default,) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop,_that.actions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameConfig extends GameConfig {
  const _GameConfig({required this.decay, required this.thresholds, required this.limits, required this.rewards, required this.shop, required this.actions}): super._();
  factory _GameConfig.fromJson(Map<String, dynamic> json) => _$GameConfigFromJson(json);

@override final  DecayConfig decay;
@override final  ThresholdsConfig thresholds;
@override final  LimitsConfig limits;
@override final  RewardsConfig rewards;
@override final  ShopConfig shop;
@override final  ActionsConfig actions;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameConfig&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop)&&(identical(other.actions, actions) || other.actions == actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop,actions);

@override
String toString() {
  return 'GameConfig(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$GameConfigCopyWith<$Res> implements $GameConfigCopyWith<$Res> {
  factory _$GameConfigCopyWith(_GameConfig value, $Res Function(_GameConfig) _then) = __$GameConfigCopyWithImpl;
@override @useResult
$Res call({
 DecayConfig decay, ThresholdsConfig thresholds, LimitsConfig limits, RewardsConfig rewards, ShopConfig shop, ActionsConfig actions
});


@override $DecayConfigCopyWith<$Res> get decay;@override $ThresholdsConfigCopyWith<$Res> get thresholds;@override $LimitsConfigCopyWith<$Res> get limits;@override $RewardsConfigCopyWith<$Res> get rewards;@override $ShopConfigCopyWith<$Res> get shop;@override $ActionsConfigCopyWith<$Res> get actions;

}
/// @nodoc
class __$GameConfigCopyWithImpl<$Res>
    implements _$GameConfigCopyWith<$Res> {
  __$GameConfigCopyWithImpl(this._self, this._then);

  final _GameConfig _self;
  final $Res Function(_GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,Object? actions = null,}) {
  return _then(_GameConfig(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfig,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfig,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfig,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfig,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfig,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as ActionsConfig,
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
}/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionsConfigCopyWith<$Res> get actions {
  
  return $ActionsConfigCopyWith<$Res>(_self.actions, (value) {
    return _then(_self.copyWith(actions: value));
  });
}
}


/// @nodoc
mixin _$DecayConfig {

 double get hungerPerHour; double get dirtinessPerHour; double get boredomPerHour;
/// Create a copy of DecayConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecayConfigCopyWith<DecayConfig> get copyWith => _$DecayConfigCopyWithImpl<DecayConfig>(this as DecayConfig, _$identity);

  /// Serializes this DecayConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecayConfig&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.boredomPerHour, boredomPerHour) || other.boredomPerHour == boredomPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,boredomPerHour);

@override
String toString() {
  return 'DecayConfig(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, boredomPerHour: $boredomPerHour)';
}


}

/// @nodoc
abstract mixin class $DecayConfigCopyWith<$Res>  {
  factory $DecayConfigCopyWith(DecayConfig value, $Res Function(DecayConfig) _then) = _$DecayConfigCopyWithImpl;
@useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double boredomPerHour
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
@pragma('vm:prefer-inline') @override $Res call({Object? hungerPerHour = null,Object? dirtinessPerHour = null,Object? boredomPerHour = null,}) {
  return _then(_self.copyWith(
hungerPerHour: null == hungerPerHour ? _self.hungerPerHour : hungerPerHour // ignore: cast_nullable_to_non_nullable
as double,dirtinessPerHour: null == dirtinessPerHour ? _self.dirtinessPerHour : dirtinessPerHour // ignore: cast_nullable_to_non_nullable
as double,boredomPerHour: null == boredomPerHour ? _self.boredomPerHour : boredomPerHour // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hungerPerHour,  double dirtinessPerHour,  double boredomPerHour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DecayConfig() when $default != null:
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.boredomPerHour);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hungerPerHour,  double dirtinessPerHour,  double boredomPerHour)  $default,) {final _that = this;
switch (_that) {
case _DecayConfig():
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.boredomPerHour);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hungerPerHour,  double dirtinessPerHour,  double boredomPerHour)?  $default,) {final _that = this;
switch (_that) {
case _DecayConfig() when $default != null:
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.boredomPerHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DecayConfig implements DecayConfig {
  const _DecayConfig({this.hungerPerHour = 5.0, this.dirtinessPerHour = 3.0, this.boredomPerHour = 4.0});
  factory _DecayConfig.fromJson(Map<String, dynamic> json) => _$DecayConfigFromJson(json);

@override@JsonKey() final  double hungerPerHour;
@override@JsonKey() final  double dirtinessPerHour;
@override@JsonKey() final  double boredomPerHour;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DecayConfig&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.boredomPerHour, boredomPerHour) || other.boredomPerHour == boredomPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,boredomPerHour);

@override
String toString() {
  return 'DecayConfig(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, boredomPerHour: $boredomPerHour)';
}


}

/// @nodoc
abstract mixin class _$DecayConfigCopyWith<$Res> implements $DecayConfigCopyWith<$Res> {
  factory _$DecayConfigCopyWith(_DecayConfig value, $Res Function(_DecayConfig) _then) = __$DecayConfigCopyWithImpl;
@override @useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double boredomPerHour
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
@override @pragma('vm:prefer-inline') $Res call({Object? hungerPerHour = null,Object? dirtinessPerHour = null,Object? boredomPerHour = null,}) {
  return _then(_DecayConfig(
hungerPerHour: null == hungerPerHour ? _self.hungerPerHour : hungerPerHour // ignore: cast_nullable_to_non_nullable
as double,dirtinessPerHour: null == dirtinessPerHour ? _self.dirtinessPerHour : dirtinessPerHour // ignore: cast_nullable_to_non_nullable
as double,boredomPerHour: null == boredomPerHour ? _self.boredomPerHour : boredomPerHour // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ThresholdsConfig {

 int get isHungry; int get isDirty; int get isBored; int get dirtinessRenderStart; int get hungerRenderStart; int get boredomRenderStart;
/// Create a copy of ThresholdsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThresholdsConfigCopyWith<ThresholdsConfig> get copyWith => _$ThresholdsConfigCopyWithImpl<ThresholdsConfig>(this as ThresholdsConfig, _$identity);

  /// Serializes this ThresholdsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThresholdsConfig&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isBored, isBored) || other.isBored == isBored)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.boredomRenderStart, boredomRenderStart) || other.boredomRenderStart == boredomRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isBored,dirtinessRenderStart,hungerRenderStart,boredomRenderStart);

@override
String toString() {
  return 'ThresholdsConfig(isHungry: $isHungry, isDirty: $isDirty, isBored: $isBored, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, boredomRenderStart: $boredomRenderStart)';
}


}

/// @nodoc
abstract mixin class $ThresholdsConfigCopyWith<$Res>  {
  factory $ThresholdsConfigCopyWith(ThresholdsConfig value, $Res Function(ThresholdsConfig) _then) = _$ThresholdsConfigCopyWithImpl;
@useResult
$Res call({
 int isHungry, int isDirty, int isBored, int dirtinessRenderStart, int hungerRenderStart, int boredomRenderStart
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
@pragma('vm:prefer-inline') @override $Res call({Object? isHungry = null,Object? isDirty = null,Object? isBored = null,Object? dirtinessRenderStart = null,Object? hungerRenderStart = null,Object? boredomRenderStart = null,}) {
  return _then(_self.copyWith(
isHungry: null == isHungry ? _self.isHungry : isHungry // ignore: cast_nullable_to_non_nullable
as int,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as int,isBored: null == isBored ? _self.isBored : isBored // ignore: cast_nullable_to_non_nullable
as int,dirtinessRenderStart: null == dirtinessRenderStart ? _self.dirtinessRenderStart : dirtinessRenderStart // ignore: cast_nullable_to_non_nullable
as int,hungerRenderStart: null == hungerRenderStart ? _self.hungerRenderStart : hungerRenderStart // ignore: cast_nullable_to_non_nullable
as int,boredomRenderStart: null == boredomRenderStart ? _self.boredomRenderStart : boredomRenderStart // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int isHungry,  int isDirty,  int isBored,  int dirtinessRenderStart,  int hungerRenderStart,  int boredomRenderStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThresholdsConfig() when $default != null:
return $default(_that.isHungry,_that.isDirty,_that.isBored,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.boredomRenderStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int isHungry,  int isDirty,  int isBored,  int dirtinessRenderStart,  int hungerRenderStart,  int boredomRenderStart)  $default,) {final _that = this;
switch (_that) {
case _ThresholdsConfig():
return $default(_that.isHungry,_that.isDirty,_that.isBored,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.boredomRenderStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int isHungry,  int isDirty,  int isBored,  int dirtinessRenderStart,  int hungerRenderStart,  int boredomRenderStart)?  $default,) {final _that = this;
switch (_that) {
case _ThresholdsConfig() when $default != null:
return $default(_that.isHungry,_that.isDirty,_that.isBored,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.boredomRenderStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThresholdsConfig implements ThresholdsConfig {
  const _ThresholdsConfig({this.isHungry = 60, this.isDirty = 60, this.isBored = 60, this.dirtinessRenderStart = 35, this.hungerRenderStart = 55, this.boredomRenderStart = 60});
  factory _ThresholdsConfig.fromJson(Map<String, dynamic> json) => _$ThresholdsConfigFromJson(json);

@override@JsonKey() final  int isHungry;
@override@JsonKey() final  int isDirty;
@override@JsonKey() final  int isBored;
@override@JsonKey() final  int dirtinessRenderStart;
@override@JsonKey() final  int hungerRenderStart;
@override@JsonKey() final  int boredomRenderStart;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThresholdsConfig&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isBored, isBored) || other.isBored == isBored)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.boredomRenderStart, boredomRenderStart) || other.boredomRenderStart == boredomRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isBored,dirtinessRenderStart,hungerRenderStart,boredomRenderStart);

@override
String toString() {
  return 'ThresholdsConfig(isHungry: $isHungry, isDirty: $isDirty, isBored: $isBored, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, boredomRenderStart: $boredomRenderStart)';
}


}

/// @nodoc
abstract mixin class _$ThresholdsConfigCopyWith<$Res> implements $ThresholdsConfigCopyWith<$Res> {
  factory _$ThresholdsConfigCopyWith(_ThresholdsConfig value, $Res Function(_ThresholdsConfig) _then) = __$ThresholdsConfigCopyWithImpl;
@override @useResult
$Res call({
 int isHungry, int isDirty, int isBored, int dirtinessRenderStart, int hungerRenderStart, int boredomRenderStart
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
@override @pragma('vm:prefer-inline') $Res call({Object? isHungry = null,Object? isDirty = null,Object? isBored = null,Object? dirtinessRenderStart = null,Object? hungerRenderStart = null,Object? boredomRenderStart = null,}) {
  return _then(_ThresholdsConfig(
isHungry: null == isHungry ? _self.isHungry : isHungry // ignore: cast_nullable_to_non_nullable
as int,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as int,isBored: null == isBored ? _self.isBored : isBored // ignore: cast_nullable_to_non_nullable
as int,dirtinessRenderStart: null == dirtinessRenderStart ? _self.dirtinessRenderStart : dirtinessRenderStart // ignore: cast_nullable_to_non_nullable
as int,hungerRenderStart: null == hungerRenderStart ? _self.hungerRenderStart : hungerRenderStart // ignore: cast_nullable_to_non_nullable
as int,boredomRenderStart: null == boredomRenderStart ? _self.boredomRenderStart : boredomRenderStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LimitsConfig {

 int get min; int get max; int get maxProgressHours;
/// Create a copy of LimitsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LimitsConfigCopyWith<LimitsConfig> get copyWith => _$LimitsConfigCopyWithImpl<LimitsConfig>(this as LimitsConfig, _$identity);

  /// Serializes this LimitsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LimitsConfig&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,maxProgressHours);

@override
String toString() {
  return 'LimitsConfig(min: $min, max: $max, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class $LimitsConfigCopyWith<$Res>  {
  factory $LimitsConfigCopyWith(LimitsConfig value, $Res Function(LimitsConfig) _then) = _$LimitsConfigCopyWithImpl;
@useResult
$Res call({
 int min, int max, int maxProgressHours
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
@pragma('vm:prefer-inline') @override $Res call({Object? min = null,Object? max = null,Object? maxProgressHours = null,}) {
  return _then(_self.copyWith(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int min,  int max,  int maxProgressHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LimitsConfig() when $default != null:
return $default(_that.min,_that.max,_that.maxProgressHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int min,  int max,  int maxProgressHours)  $default,) {final _that = this;
switch (_that) {
case _LimitsConfig():
return $default(_that.min,_that.max,_that.maxProgressHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int min,  int max,  int maxProgressHours)?  $default,) {final _that = this;
switch (_that) {
case _LimitsConfig() when $default != null:
return $default(_that.min,_that.max,_that.maxProgressHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LimitsConfig implements LimitsConfig {
  const _LimitsConfig({this.min = 0, this.max = 100, this.maxProgressHours = 24});
  factory _LimitsConfig.fromJson(Map<String, dynamic> json) => _$LimitsConfigFromJson(json);

@override@JsonKey() final  int min;
@override@JsonKey() final  int max;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LimitsConfig&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,maxProgressHours);

@override
String toString() {
  return 'LimitsConfig(min: $min, max: $max, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class _$LimitsConfigCopyWith<$Res> implements $LimitsConfigCopyWith<$Res> {
  factory _$LimitsConfigCopyWith(_LimitsConfig value, $Res Function(_LimitsConfig) _then) = __$LimitsConfigCopyWithImpl;
@override @useResult
$Res call({
 int min, int max, int maxProgressHours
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
@override @pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,Object? maxProgressHours = null,}) {
  return _then(_LimitsConfig(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,maxProgressHours: null == maxProgressHours ? _self.maxProgressHours : maxProgressHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MinigameRewardsConfig {

 int get baseSoft; int get softPerScore; int get maxSoft;
/// Create a copy of MinigameRewardsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinigameRewardsConfigCopyWith<MinigameRewardsConfig> get copyWith => _$MinigameRewardsConfigCopyWithImpl<MinigameRewardsConfig>(this as MinigameRewardsConfig, _$identity);

  /// Serializes this MinigameRewardsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinigameRewardsConfig&&(identical(other.baseSoft, baseSoft) || other.baseSoft == baseSoft)&&(identical(other.softPerScore, softPerScore) || other.softPerScore == softPerScore)&&(identical(other.maxSoft, maxSoft) || other.maxSoft == maxSoft));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseSoft,softPerScore,maxSoft);

@override
String toString() {
  return 'MinigameRewardsConfig(baseSoft: $baseSoft, softPerScore: $softPerScore, maxSoft: $maxSoft)';
}


}

/// @nodoc
abstract mixin class $MinigameRewardsConfigCopyWith<$Res>  {
  factory $MinigameRewardsConfigCopyWith(MinigameRewardsConfig value, $Res Function(MinigameRewardsConfig) _then) = _$MinigameRewardsConfigCopyWithImpl;
@useResult
$Res call({
 int baseSoft, int softPerScore, int maxSoft
});




}
/// @nodoc
class _$MinigameRewardsConfigCopyWithImpl<$Res>
    implements $MinigameRewardsConfigCopyWith<$Res> {
  _$MinigameRewardsConfigCopyWithImpl(this._self, this._then);

  final MinigameRewardsConfig _self;
  final $Res Function(MinigameRewardsConfig) _then;

/// Create a copy of MinigameRewardsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseSoft = null,Object? softPerScore = null,Object? maxSoft = null,}) {
  return _then(_self.copyWith(
baseSoft: null == baseSoft ? _self.baseSoft : baseSoft // ignore: cast_nullable_to_non_nullable
as int,softPerScore: null == softPerScore ? _self.softPerScore : softPerScore // ignore: cast_nullable_to_non_nullable
as int,maxSoft: null == maxSoft ? _self.maxSoft : maxSoft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MinigameRewardsConfig].
extension MinigameRewardsConfigPatterns on MinigameRewardsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinigameRewardsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinigameRewardsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinigameRewardsConfig value)  $default,){
final _that = this;
switch (_that) {
case _MinigameRewardsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinigameRewardsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _MinigameRewardsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int baseSoft,  int softPerScore,  int maxSoft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MinigameRewardsConfig() when $default != null:
return $default(_that.baseSoft,_that.softPerScore,_that.maxSoft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int baseSoft,  int softPerScore,  int maxSoft)  $default,) {final _that = this;
switch (_that) {
case _MinigameRewardsConfig():
return $default(_that.baseSoft,_that.softPerScore,_that.maxSoft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int baseSoft,  int softPerScore,  int maxSoft)?  $default,) {final _that = this;
switch (_that) {
case _MinigameRewardsConfig() when $default != null:
return $default(_that.baseSoft,_that.softPerScore,_that.maxSoft);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinigameRewardsConfig implements MinigameRewardsConfig {
  const _MinigameRewardsConfig({this.baseSoft = 10, this.softPerScore = 1, this.maxSoft = 200});
  factory _MinigameRewardsConfig.fromJson(Map<String, dynamic> json) => _$MinigameRewardsConfigFromJson(json);

@override@JsonKey() final  int baseSoft;
@override@JsonKey() final  int softPerScore;
@override@JsonKey() final  int maxSoft;

/// Create a copy of MinigameRewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinigameRewardsConfigCopyWith<_MinigameRewardsConfig> get copyWith => __$MinigameRewardsConfigCopyWithImpl<_MinigameRewardsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinigameRewardsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinigameRewardsConfig&&(identical(other.baseSoft, baseSoft) || other.baseSoft == baseSoft)&&(identical(other.softPerScore, softPerScore) || other.softPerScore == softPerScore)&&(identical(other.maxSoft, maxSoft) || other.maxSoft == maxSoft));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseSoft,softPerScore,maxSoft);

@override
String toString() {
  return 'MinigameRewardsConfig(baseSoft: $baseSoft, softPerScore: $softPerScore, maxSoft: $maxSoft)';
}


}

/// @nodoc
abstract mixin class _$MinigameRewardsConfigCopyWith<$Res> implements $MinigameRewardsConfigCopyWith<$Res> {
  factory _$MinigameRewardsConfigCopyWith(_MinigameRewardsConfig value, $Res Function(_MinigameRewardsConfig) _then) = __$MinigameRewardsConfigCopyWithImpl;
@override @useResult
$Res call({
 int baseSoft, int softPerScore, int maxSoft
});




}
/// @nodoc
class __$MinigameRewardsConfigCopyWithImpl<$Res>
    implements _$MinigameRewardsConfigCopyWith<$Res> {
  __$MinigameRewardsConfigCopyWithImpl(this._self, this._then);

  final _MinigameRewardsConfig _self;
  final $Res Function(_MinigameRewardsConfig) _then;

/// Create a copy of MinigameRewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseSoft = null,Object? softPerScore = null,Object? maxSoft = null,}) {
  return _then(_MinigameRewardsConfig(
baseSoft: null == baseSoft ? _self.baseSoft : baseSoft // ignore: cast_nullable_to_non_nullable
as int,softPerScore: null == softPerScore ? _self.softPerScore : softPerScore // ignore: cast_nullable_to_non_nullable
as int,maxSoft: null == maxSoft ? _self.maxSoft : maxSoft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RewardsConfig {

 int get minigameBase; int get rewardedAdBase; MinigameRewardsConfig get minigame;
/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsConfigCopyWith<RewardsConfig> get copyWith => _$RewardsConfigCopyWithImpl<RewardsConfig>(this as RewardsConfig, _$identity);

  /// Serializes this RewardsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsConfig&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase)&&(identical(other.minigame, minigame) || other.minigame == minigame));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase,minigame);

@override
String toString() {
  return 'RewardsConfig(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase, minigame: $minigame)';
}


}

/// @nodoc
abstract mixin class $RewardsConfigCopyWith<$Res>  {
  factory $RewardsConfigCopyWith(RewardsConfig value, $Res Function(RewardsConfig) _then) = _$RewardsConfigCopyWithImpl;
@useResult
$Res call({
 int minigameBase, int rewardedAdBase, MinigameRewardsConfig minigame
});


$MinigameRewardsConfigCopyWith<$Res> get minigame;

}
/// @nodoc
class _$RewardsConfigCopyWithImpl<$Res>
    implements $RewardsConfigCopyWith<$Res> {
  _$RewardsConfigCopyWithImpl(this._self, this._then);

  final RewardsConfig _self;
  final $Res Function(RewardsConfig) _then;

/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,Object? minigame = null,}) {
  return _then(_self.copyWith(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,minigame: null == minigame ? _self.minigame : minigame // ignore: cast_nullable_to_non_nullable
as MinigameRewardsConfig,
  ));
}
/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MinigameRewardsConfigCopyWith<$Res> get minigame {
  
  return $MinigameRewardsConfigCopyWith<$Res>(_self.minigame, (value) {
    return _then(_self.copyWith(minigame: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase,  MinigameRewardsConfig minigame)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsConfig() when $default != null:
return $default(_that.minigameBase,_that.rewardedAdBase,_that.minigame);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase,  MinigameRewardsConfig minigame)  $default,) {final _that = this;
switch (_that) {
case _RewardsConfig():
return $default(_that.minigameBase,_that.rewardedAdBase,_that.minigame);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minigameBase,  int rewardedAdBase,  MinigameRewardsConfig minigame)?  $default,) {final _that = this;
switch (_that) {
case _RewardsConfig() when $default != null:
return $default(_that.minigameBase,_that.rewardedAdBase,_that.minigame);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardsConfig implements RewardsConfig {
  const _RewardsConfig({this.minigameBase = 10, this.rewardedAdBase = 25, this.minigame = const MinigameRewardsConfig()});
  factory _RewardsConfig.fromJson(Map<String, dynamic> json) => _$RewardsConfigFromJson(json);

@override@JsonKey() final  int minigameBase;
@override@JsonKey() final  int rewardedAdBase;
@override@JsonKey() final  MinigameRewardsConfig minigame;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsConfig&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase)&&(identical(other.minigame, minigame) || other.minigame == minigame));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase,minigame);

@override
String toString() {
  return 'RewardsConfig(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase, minigame: $minigame)';
}


}

/// @nodoc
abstract mixin class _$RewardsConfigCopyWith<$Res> implements $RewardsConfigCopyWith<$Res> {
  factory _$RewardsConfigCopyWith(_RewardsConfig value, $Res Function(_RewardsConfig) _then) = __$RewardsConfigCopyWithImpl;
@override @useResult
$Res call({
 int minigameBase, int rewardedAdBase, MinigameRewardsConfig minigame
});


@override $MinigameRewardsConfigCopyWith<$Res> get minigame;

}
/// @nodoc
class __$RewardsConfigCopyWithImpl<$Res>
    implements _$RewardsConfigCopyWith<$Res> {
  __$RewardsConfigCopyWithImpl(this._self, this._then);

  final _RewardsConfig _self;
  final $Res Function(_RewardsConfig) _then;

/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,Object? minigame = null,}) {
  return _then(_RewardsConfig(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,minigame: null == minigame ? _self.minigame : minigame // ignore: cast_nullable_to_non_nullable
as MinigameRewardsConfig,
  ));
}

/// Create a copy of RewardsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MinigameRewardsConfigCopyWith<$Res> get minigame {
  
  return $MinigameRewardsConfigCopyWith<$Res>(_self.minigame, (value) {
    return _then(_self.copyWith(minigame: value));
  });
}
}


/// @nodoc
mixin _$ShopItem {

 String get id; String get title; int get priceSoft; AccessorySlot get slot; String get accessoryKey; String? get assetPath;
/// Create a copy of ShopItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopItemCopyWith<ShopItem> get copyWith => _$ShopItemCopyWithImpl<ShopItem>(this as ShopItem, _$identity);

  /// Serializes this ShopItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.priceSoft, priceSoft) || other.priceSoft == priceSoft)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.accessoryKey, accessoryKey) || other.accessoryKey == accessoryKey)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,priceSoft,slot,accessoryKey,assetPath);

@override
String toString() {
  return 'ShopItem(id: $id, title: $title, priceSoft: $priceSoft, slot: $slot, accessoryKey: $accessoryKey, assetPath: $assetPath)';
}


}

/// @nodoc
abstract mixin class $ShopItemCopyWith<$Res>  {
  factory $ShopItemCopyWith(ShopItem value, $Res Function(ShopItem) _then) = _$ShopItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, int priceSoft, AccessorySlot slot, String accessoryKey, String? assetPath
});




}
/// @nodoc
class _$ShopItemCopyWithImpl<$Res>
    implements $ShopItemCopyWith<$Res> {
  _$ShopItemCopyWithImpl(this._self, this._then);

  final ShopItem _self;
  final $Res Function(ShopItem) _then;

/// Create a copy of ShopItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? priceSoft = null,Object? slot = null,Object? accessoryKey = null,Object? assetPath = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,priceSoft: null == priceSoft ? _self.priceSoft : priceSoft // ignore: cast_nullable_to_non_nullable
as int,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as AccessorySlot,accessoryKey: null == accessoryKey ? _self.accessoryKey : accessoryKey // ignore: cast_nullable_to_non_nullable
as String,assetPath: freezed == assetPath ? _self.assetPath : assetPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopItem].
extension ShopItemPatterns on ShopItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopItem value)  $default,){
final _that = this;
switch (_that) {
case _ShopItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopItem value)?  $default,){
final _that = this;
switch (_that) {
case _ShopItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int priceSoft,  AccessorySlot slot,  String accessoryKey,  String? assetPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopItem() when $default != null:
return $default(_that.id,_that.title,_that.priceSoft,_that.slot,_that.accessoryKey,_that.assetPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int priceSoft,  AccessorySlot slot,  String accessoryKey,  String? assetPath)  $default,) {final _that = this;
switch (_that) {
case _ShopItem():
return $default(_that.id,_that.title,_that.priceSoft,_that.slot,_that.accessoryKey,_that.assetPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int priceSoft,  AccessorySlot slot,  String accessoryKey,  String? assetPath)?  $default,) {final _that = this;
switch (_that) {
case _ShopItem() when $default != null:
return $default(_that.id,_that.title,_that.priceSoft,_that.slot,_that.accessoryKey,_that.assetPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopItem implements ShopItem {
  const _ShopItem({required this.id, required this.title, required this.priceSoft, required this.slot, required this.accessoryKey, this.assetPath});
  factory _ShopItem.fromJson(Map<String, dynamic> json) => _$ShopItemFromJson(json);

@override final  String id;
@override final  String title;
@override final  int priceSoft;
@override final  AccessorySlot slot;
@override final  String accessoryKey;
@override final  String? assetPath;

/// Create a copy of ShopItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopItemCopyWith<_ShopItem> get copyWith => __$ShopItemCopyWithImpl<_ShopItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.priceSoft, priceSoft) || other.priceSoft == priceSoft)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.accessoryKey, accessoryKey) || other.accessoryKey == accessoryKey)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,priceSoft,slot,accessoryKey,assetPath);

@override
String toString() {
  return 'ShopItem(id: $id, title: $title, priceSoft: $priceSoft, slot: $slot, accessoryKey: $accessoryKey, assetPath: $assetPath)';
}


}

/// @nodoc
abstract mixin class _$ShopItemCopyWith<$Res> implements $ShopItemCopyWith<$Res> {
  factory _$ShopItemCopyWith(_ShopItem value, $Res Function(_ShopItem) _then) = __$ShopItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int priceSoft, AccessorySlot slot, String accessoryKey, String? assetPath
});




}
/// @nodoc
class __$ShopItemCopyWithImpl<$Res>
    implements _$ShopItemCopyWith<$Res> {
  __$ShopItemCopyWithImpl(this._self, this._then);

  final _ShopItem _self;
  final $Res Function(_ShopItem) _then;

/// Create a copy of ShopItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? priceSoft = null,Object? slot = null,Object? accessoryKey = null,Object? assetPath = freezed,}) {
  return _then(_ShopItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,priceSoft: null == priceSoft ? _self.priceSoft : priceSoft // ignore: cast_nullable_to_non_nullable
as int,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as AccessorySlot,accessoryKey: null == accessoryKey ? _self.accessoryKey : accessoryKey // ignore: cast_nullable_to_non_nullable
as String,assetPath: freezed == assetPath ? _self.assetPath : assetPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShopConfig {

 List<ShopItem> get items;
/// Create a copy of ShopConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopConfigCopyWith<ShopConfig> get copyWith => _$ShopConfigCopyWithImpl<ShopConfig>(this as ShopConfig, _$identity);

  /// Serializes this ShopConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopConfig&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ShopConfig(items: $items)';
}


}

/// @nodoc
abstract mixin class $ShopConfigCopyWith<$Res>  {
  factory $ShopConfigCopyWith(ShopConfig value, $Res Function(ShopConfig) _then) = _$ShopConfigCopyWithImpl;
@useResult
$Res call({
 List<ShopItem> items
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
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ShopItem>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShopItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopConfig() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShopItem> items)  $default,) {final _that = this;
switch (_that) {
case _ShopConfig():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShopItem> items)?  $default,) {final _that = this;
switch (_that) {
case _ShopConfig() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopConfig implements ShopConfig {
  const _ShopConfig({final  List<ShopItem> items = const []}): _items = items;
  factory _ShopConfig.fromJson(Map<String, dynamic> json) => _$ShopConfigFromJson(json);

 final  List<ShopItem> _items;
@override@JsonKey() List<ShopItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopConfig&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ShopConfig(items: $items)';
}


}

/// @nodoc
abstract mixin class _$ShopConfigCopyWith<$Res> implements $ShopConfigCopyWith<$Res> {
  factory _$ShopConfigCopyWith(_ShopConfig value, $Res Function(_ShopConfig) _then) = __$ShopConfigCopyWithImpl;
@override @useResult
$Res call({
 List<ShopItem> items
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
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_ShopConfig(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ShopItem>,
  ));
}


}


/// @nodoc
mixin _$ActionConfig {

 int get deltaHunger; int get deltaDirtiness; int get deltaBoredom;
/// Create a copy of ActionConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<ActionConfig> get copyWith => _$ActionConfigCopyWithImpl<ActionConfig>(this as ActionConfig, _$identity);

  /// Serializes this ActionConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionConfig&&(identical(other.deltaHunger, deltaHunger) || other.deltaHunger == deltaHunger)&&(identical(other.deltaDirtiness, deltaDirtiness) || other.deltaDirtiness == deltaDirtiness)&&(identical(other.deltaBoredom, deltaBoredom) || other.deltaBoredom == deltaBoredom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deltaHunger,deltaDirtiness,deltaBoredom);

@override
String toString() {
  return 'ActionConfig(deltaHunger: $deltaHunger, deltaDirtiness: $deltaDirtiness, deltaBoredom: $deltaBoredom)';
}


}

/// @nodoc
abstract mixin class $ActionConfigCopyWith<$Res>  {
  factory $ActionConfigCopyWith(ActionConfig value, $Res Function(ActionConfig) _then) = _$ActionConfigCopyWithImpl;
@useResult
$Res call({
 int deltaHunger, int deltaDirtiness, int deltaBoredom
});




}
/// @nodoc
class _$ActionConfigCopyWithImpl<$Res>
    implements $ActionConfigCopyWith<$Res> {
  _$ActionConfigCopyWithImpl(this._self, this._then);

  final ActionConfig _self;
  final $Res Function(ActionConfig) _then;

/// Create a copy of ActionConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deltaHunger = null,Object? deltaDirtiness = null,Object? deltaBoredom = null,}) {
  return _then(_self.copyWith(
deltaHunger: null == deltaHunger ? _self.deltaHunger : deltaHunger // ignore: cast_nullable_to_non_nullable
as int,deltaDirtiness: null == deltaDirtiness ? _self.deltaDirtiness : deltaDirtiness // ignore: cast_nullable_to_non_nullable
as int,deltaBoredom: null == deltaBoredom ? _self.deltaBoredom : deltaBoredom // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionConfig].
extension ActionConfigPatterns on ActionConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionConfig value)  $default,){
final _that = this;
switch (_that) {
case _ActionConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ActionConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int deltaHunger,  int deltaDirtiness,  int deltaBoredom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionConfig() when $default != null:
return $default(_that.deltaHunger,_that.deltaDirtiness,_that.deltaBoredom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int deltaHunger,  int deltaDirtiness,  int deltaBoredom)  $default,) {final _that = this;
switch (_that) {
case _ActionConfig():
return $default(_that.deltaHunger,_that.deltaDirtiness,_that.deltaBoredom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int deltaHunger,  int deltaDirtiness,  int deltaBoredom)?  $default,) {final _that = this;
switch (_that) {
case _ActionConfig() when $default != null:
return $default(_that.deltaHunger,_that.deltaDirtiness,_that.deltaBoredom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionConfig implements ActionConfig {
  const _ActionConfig({this.deltaHunger = 0, this.deltaDirtiness = 0, this.deltaBoredom = 0});
  factory _ActionConfig.fromJson(Map<String, dynamic> json) => _$ActionConfigFromJson(json);

@override@JsonKey() final  int deltaHunger;
@override@JsonKey() final  int deltaDirtiness;
@override@JsonKey() final  int deltaBoredom;

/// Create a copy of ActionConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionConfigCopyWith<_ActionConfig> get copyWith => __$ActionConfigCopyWithImpl<_ActionConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionConfig&&(identical(other.deltaHunger, deltaHunger) || other.deltaHunger == deltaHunger)&&(identical(other.deltaDirtiness, deltaDirtiness) || other.deltaDirtiness == deltaDirtiness)&&(identical(other.deltaBoredom, deltaBoredom) || other.deltaBoredom == deltaBoredom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deltaHunger,deltaDirtiness,deltaBoredom);

@override
String toString() {
  return 'ActionConfig(deltaHunger: $deltaHunger, deltaDirtiness: $deltaDirtiness, deltaBoredom: $deltaBoredom)';
}


}

/// @nodoc
abstract mixin class _$ActionConfigCopyWith<$Res> implements $ActionConfigCopyWith<$Res> {
  factory _$ActionConfigCopyWith(_ActionConfig value, $Res Function(_ActionConfig) _then) = __$ActionConfigCopyWithImpl;
@override @useResult
$Res call({
 int deltaHunger, int deltaDirtiness, int deltaBoredom
});




}
/// @nodoc
class __$ActionConfigCopyWithImpl<$Res>
    implements _$ActionConfigCopyWith<$Res> {
  __$ActionConfigCopyWithImpl(this._self, this._then);

  final _ActionConfig _self;
  final $Res Function(_ActionConfig) _then;

/// Create a copy of ActionConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deltaHunger = null,Object? deltaDirtiness = null,Object? deltaBoredom = null,}) {
  return _then(_ActionConfig(
deltaHunger: null == deltaHunger ? _self.deltaHunger : deltaHunger // ignore: cast_nullable_to_non_nullable
as int,deltaDirtiness: null == deltaDirtiness ? _self.deltaDirtiness : deltaDirtiness // ignore: cast_nullable_to_non_nullable
as int,deltaBoredom: null == deltaBoredom ? _self.deltaBoredom : deltaBoredom // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ActionsConfig {

 ActionConfig get feed; ActionConfig get clean; ActionConfig get play;
/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionsConfigCopyWith<ActionsConfig> get copyWith => _$ActionsConfigCopyWithImpl<ActionsConfig>(this as ActionsConfig, _$identity);

  /// Serializes this ActionsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionsConfig&&(identical(other.feed, feed) || other.feed == feed)&&(identical(other.clean, clean) || other.clean == clean)&&(identical(other.play, play) || other.play == play));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,feed,clean,play);

@override
String toString() {
  return 'ActionsConfig(feed: $feed, clean: $clean, play: $play)';
}


}

/// @nodoc
abstract mixin class $ActionsConfigCopyWith<$Res>  {
  factory $ActionsConfigCopyWith(ActionsConfig value, $Res Function(ActionsConfig) _then) = _$ActionsConfigCopyWithImpl;
@useResult
$Res call({
 ActionConfig feed, ActionConfig clean, ActionConfig play
});


$ActionConfigCopyWith<$Res> get feed;$ActionConfigCopyWith<$Res> get clean;$ActionConfigCopyWith<$Res> get play;

}
/// @nodoc
class _$ActionsConfigCopyWithImpl<$Res>
    implements $ActionsConfigCopyWith<$Res> {
  _$ActionsConfigCopyWithImpl(this._self, this._then);

  final ActionsConfig _self;
  final $Res Function(ActionsConfig) _then;

/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? feed = null,Object? clean = null,Object? play = null,}) {
  return _then(_self.copyWith(
feed: null == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as ActionConfig,clean: null == clean ? _self.clean : clean // ignore: cast_nullable_to_non_nullable
as ActionConfig,play: null == play ? _self.play : play // ignore: cast_nullable_to_non_nullable
as ActionConfig,
  ));
}
/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<$Res> get feed {
  
  return $ActionConfigCopyWith<$Res>(_self.feed, (value) {
    return _then(_self.copyWith(feed: value));
  });
}/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<$Res> get clean {
  
  return $ActionConfigCopyWith<$Res>(_self.clean, (value) {
    return _then(_self.copyWith(clean: value));
  });
}/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<$Res> get play {
  
  return $ActionConfigCopyWith<$Res>(_self.play, (value) {
    return _then(_self.copyWith(play: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionsConfig].
extension ActionsConfigPatterns on ActionsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionsConfig value)  $default,){
final _that = this;
switch (_that) {
case _ActionsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ActionsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ActionConfig feed,  ActionConfig clean,  ActionConfig play)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionsConfig() when $default != null:
return $default(_that.feed,_that.clean,_that.play);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ActionConfig feed,  ActionConfig clean,  ActionConfig play)  $default,) {final _that = this;
switch (_that) {
case _ActionsConfig():
return $default(_that.feed,_that.clean,_that.play);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ActionConfig feed,  ActionConfig clean,  ActionConfig play)?  $default,) {final _that = this;
switch (_that) {
case _ActionsConfig() when $default != null:
return $default(_that.feed,_that.clean,_that.play);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionsConfig implements ActionsConfig {
  const _ActionsConfig({required this.feed, required this.clean, required this.play});
  factory _ActionsConfig.fromJson(Map<String, dynamic> json) => _$ActionsConfigFromJson(json);

@override final  ActionConfig feed;
@override final  ActionConfig clean;
@override final  ActionConfig play;

/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionsConfigCopyWith<_ActionsConfig> get copyWith => __$ActionsConfigCopyWithImpl<_ActionsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionsConfig&&(identical(other.feed, feed) || other.feed == feed)&&(identical(other.clean, clean) || other.clean == clean)&&(identical(other.play, play) || other.play == play));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,feed,clean,play);

@override
String toString() {
  return 'ActionsConfig(feed: $feed, clean: $clean, play: $play)';
}


}

/// @nodoc
abstract mixin class _$ActionsConfigCopyWith<$Res> implements $ActionsConfigCopyWith<$Res> {
  factory _$ActionsConfigCopyWith(_ActionsConfig value, $Res Function(_ActionsConfig) _then) = __$ActionsConfigCopyWithImpl;
@override @useResult
$Res call({
 ActionConfig feed, ActionConfig clean, ActionConfig play
});


@override $ActionConfigCopyWith<$Res> get feed;@override $ActionConfigCopyWith<$Res> get clean;@override $ActionConfigCopyWith<$Res> get play;

}
/// @nodoc
class __$ActionsConfigCopyWithImpl<$Res>
    implements _$ActionsConfigCopyWith<$Res> {
  __$ActionsConfigCopyWithImpl(this._self, this._then);

  final _ActionsConfig _self;
  final $Res Function(_ActionsConfig) _then;

/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? feed = null,Object? clean = null,Object? play = null,}) {
  return _then(_ActionsConfig(
feed: null == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as ActionConfig,clean: null == clean ? _self.clean : clean // ignore: cast_nullable_to_non_nullable
as ActionConfig,play: null == play ? _self.play : play // ignore: cast_nullable_to_non_nullable
as ActionConfig,
  ));
}

/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<$Res> get feed {
  
  return $ActionConfigCopyWith<$Res>(_self.feed, (value) {
    return _then(_self.copyWith(feed: value));
  });
}/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<$Res> get clean {
  
  return $ActionConfigCopyWith<$Res>(_self.clean, (value) {
    return _then(_self.copyWith(clean: value));
  });
}/// Create a copy of ActionsConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigCopyWith<$Res> get play {
  
  return $ActionConfigCopyWith<$Res>(_self.play, (value) {
    return _then(_self.copyWith(play: value));
  });
}
}

// dart format on
