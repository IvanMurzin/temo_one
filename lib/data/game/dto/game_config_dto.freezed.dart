// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_config_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameConfigDto {

 DecayConfigDto get decay; ThresholdsConfigDto get thresholds; LimitsConfigDto get limits; RewardsConfigDto get rewards; ShopConfigDto get shop; ActionsConfigDto get actions;
/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameConfigDtoCopyWith<GameConfigDto> get copyWith => _$GameConfigDtoCopyWithImpl<GameConfigDto>(this as GameConfigDto, _$identity);

  /// Serializes this GameConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameConfigDto&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop)&&(identical(other.actions, actions) || other.actions == actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop,actions);

@override
String toString() {
  return 'GameConfigDto(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop, actions: $actions)';
}


}

/// @nodoc
abstract mixin class $GameConfigDtoCopyWith<$Res>  {
  factory $GameConfigDtoCopyWith(GameConfigDto value, $Res Function(GameConfigDto) _then) = _$GameConfigDtoCopyWithImpl;
@useResult
$Res call({
 DecayConfigDto decay, ThresholdsConfigDto thresholds, LimitsConfigDto limits, RewardsConfigDto rewards, ShopConfigDto shop, ActionsConfigDto actions
});


$DecayConfigDtoCopyWith<$Res> get decay;$ThresholdsConfigDtoCopyWith<$Res> get thresholds;$LimitsConfigDtoCopyWith<$Res> get limits;$RewardsConfigDtoCopyWith<$Res> get rewards;$ShopConfigDtoCopyWith<$Res> get shop;$ActionsConfigDtoCopyWith<$Res> get actions;

}
/// @nodoc
class _$GameConfigDtoCopyWithImpl<$Res>
    implements $GameConfigDtoCopyWith<$Res> {
  _$GameConfigDtoCopyWithImpl(this._self, this._then);

  final GameConfigDto _self;
  final $Res Function(GameConfigDto) _then;

/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,Object? actions = null,}) {
  return _then(_self.copyWith(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfigDto,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfigDto,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfigDto,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfigDto,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfigDto,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as ActionsConfigDto,
  ));
}
/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DecayConfigDtoCopyWith<$Res> get decay {
  
  return $DecayConfigDtoCopyWith<$Res>(_self.decay, (value) {
    return _then(_self.copyWith(decay: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThresholdsConfigDtoCopyWith<$Res> get thresholds {
  
  return $ThresholdsConfigDtoCopyWith<$Res>(_self.thresholds, (value) {
    return _then(_self.copyWith(thresholds: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LimitsConfigDtoCopyWith<$Res> get limits {
  
  return $LimitsConfigDtoCopyWith<$Res>(_self.limits, (value) {
    return _then(_self.copyWith(limits: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardsConfigDtoCopyWith<$Res> get rewards {
  
  return $RewardsConfigDtoCopyWith<$Res>(_self.rewards, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShopConfigDtoCopyWith<$Res> get shop {
  
  return $ShopConfigDtoCopyWith<$Res>(_self.shop, (value) {
    return _then(_self.copyWith(shop: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionsConfigDtoCopyWith<$Res> get actions {
  
  return $ActionsConfigDtoCopyWith<$Res>(_self.actions, (value) {
    return _then(_self.copyWith(actions: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameConfigDto].
extension GameConfigDtoPatterns on GameConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _GameConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _GameConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DecayConfigDto decay,  ThresholdsConfigDto thresholds,  LimitsConfigDto limits,  RewardsConfigDto rewards,  ShopConfigDto shop,  ActionsConfigDto actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameConfigDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DecayConfigDto decay,  ThresholdsConfigDto thresholds,  LimitsConfigDto limits,  RewardsConfigDto rewards,  ShopConfigDto shop,  ActionsConfigDto actions)  $default,) {final _that = this;
switch (_that) {
case _GameConfigDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DecayConfigDto decay,  ThresholdsConfigDto thresholds,  LimitsConfigDto limits,  RewardsConfigDto rewards,  ShopConfigDto shop,  ActionsConfigDto actions)?  $default,) {final _that = this;
switch (_that) {
case _GameConfigDto() when $default != null:
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop,_that.actions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameConfigDto implements GameConfigDto {
  const _GameConfigDto({required this.decay, required this.thresholds, required this.limits, required this.rewards, required this.shop, required this.actions});
  factory _GameConfigDto.fromJson(Map<String, dynamic> json) => _$GameConfigDtoFromJson(json);

@override final  DecayConfigDto decay;
@override final  ThresholdsConfigDto thresholds;
@override final  LimitsConfigDto limits;
@override final  RewardsConfigDto rewards;
@override final  ShopConfigDto shop;
@override final  ActionsConfigDto actions;

/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameConfigDtoCopyWith<_GameConfigDto> get copyWith => __$GameConfigDtoCopyWithImpl<_GameConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameConfigDto&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop)&&(identical(other.actions, actions) || other.actions == actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop,actions);

@override
String toString() {
  return 'GameConfigDto(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$GameConfigDtoCopyWith<$Res> implements $GameConfigDtoCopyWith<$Res> {
  factory _$GameConfigDtoCopyWith(_GameConfigDto value, $Res Function(_GameConfigDto) _then) = __$GameConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 DecayConfigDto decay, ThresholdsConfigDto thresholds, LimitsConfigDto limits, RewardsConfigDto rewards, ShopConfigDto shop, ActionsConfigDto actions
});


@override $DecayConfigDtoCopyWith<$Res> get decay;@override $ThresholdsConfigDtoCopyWith<$Res> get thresholds;@override $LimitsConfigDtoCopyWith<$Res> get limits;@override $RewardsConfigDtoCopyWith<$Res> get rewards;@override $ShopConfigDtoCopyWith<$Res> get shop;@override $ActionsConfigDtoCopyWith<$Res> get actions;

}
/// @nodoc
class __$GameConfigDtoCopyWithImpl<$Res>
    implements _$GameConfigDtoCopyWith<$Res> {
  __$GameConfigDtoCopyWithImpl(this._self, this._then);

  final _GameConfigDto _self;
  final $Res Function(_GameConfigDto) _then;

/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,Object? actions = null,}) {
  return _then(_GameConfigDto(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfigDto,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfigDto,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfigDto,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfigDto,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfigDto,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as ActionsConfigDto,
  ));
}

/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DecayConfigDtoCopyWith<$Res> get decay {
  
  return $DecayConfigDtoCopyWith<$Res>(_self.decay, (value) {
    return _then(_self.copyWith(decay: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThresholdsConfigDtoCopyWith<$Res> get thresholds {
  
  return $ThresholdsConfigDtoCopyWith<$Res>(_self.thresholds, (value) {
    return _then(_self.copyWith(thresholds: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LimitsConfigDtoCopyWith<$Res> get limits {
  
  return $LimitsConfigDtoCopyWith<$Res>(_self.limits, (value) {
    return _then(_self.copyWith(limits: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardsConfigDtoCopyWith<$Res> get rewards {
  
  return $RewardsConfigDtoCopyWith<$Res>(_self.rewards, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShopConfigDtoCopyWith<$Res> get shop {
  
  return $ShopConfigDtoCopyWith<$Res>(_self.shop, (value) {
    return _then(_self.copyWith(shop: value));
  });
}/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionsConfigDtoCopyWith<$Res> get actions {
  
  return $ActionsConfigDtoCopyWith<$Res>(_self.actions, (value) {
    return _then(_self.copyWith(actions: value));
  });
}
}


/// @nodoc
mixin _$DecayConfigDto {

 double get hungerPerHour; double get dirtinessPerHour; double get boredomPerHour;
/// Create a copy of DecayConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecayConfigDtoCopyWith<DecayConfigDto> get copyWith => _$DecayConfigDtoCopyWithImpl<DecayConfigDto>(this as DecayConfigDto, _$identity);

  /// Serializes this DecayConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecayConfigDto&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.boredomPerHour, boredomPerHour) || other.boredomPerHour == boredomPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,boredomPerHour);

@override
String toString() {
  return 'DecayConfigDto(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, boredomPerHour: $boredomPerHour)';
}


}

/// @nodoc
abstract mixin class $DecayConfigDtoCopyWith<$Res>  {
  factory $DecayConfigDtoCopyWith(DecayConfigDto value, $Res Function(DecayConfigDto) _then) = _$DecayConfigDtoCopyWithImpl;
@useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double boredomPerHour
});




}
/// @nodoc
class _$DecayConfigDtoCopyWithImpl<$Res>
    implements $DecayConfigDtoCopyWith<$Res> {
  _$DecayConfigDtoCopyWithImpl(this._self, this._then);

  final DecayConfigDto _self;
  final $Res Function(DecayConfigDto) _then;

/// Create a copy of DecayConfigDto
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


/// Adds pattern-matching-related methods to [DecayConfigDto].
extension DecayConfigDtoPatterns on DecayConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DecayConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DecayConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DecayConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _DecayConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DecayConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _DecayConfigDto() when $default != null:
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
case _DecayConfigDto() when $default != null:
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
case _DecayConfigDto():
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
case _DecayConfigDto() when $default != null:
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.boredomPerHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DecayConfigDto implements DecayConfigDto {
  const _DecayConfigDto({this.hungerPerHour = 5.0, this.dirtinessPerHour = 3.0, this.boredomPerHour = 4.0});
  factory _DecayConfigDto.fromJson(Map<String, dynamic> json) => _$DecayConfigDtoFromJson(json);

@override@JsonKey() final  double hungerPerHour;
@override@JsonKey() final  double dirtinessPerHour;
@override@JsonKey() final  double boredomPerHour;

/// Create a copy of DecayConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DecayConfigDtoCopyWith<_DecayConfigDto> get copyWith => __$DecayConfigDtoCopyWithImpl<_DecayConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DecayConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DecayConfigDto&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.boredomPerHour, boredomPerHour) || other.boredomPerHour == boredomPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,boredomPerHour);

@override
String toString() {
  return 'DecayConfigDto(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, boredomPerHour: $boredomPerHour)';
}


}

/// @nodoc
abstract mixin class _$DecayConfigDtoCopyWith<$Res> implements $DecayConfigDtoCopyWith<$Res> {
  factory _$DecayConfigDtoCopyWith(_DecayConfigDto value, $Res Function(_DecayConfigDto) _then) = __$DecayConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double boredomPerHour
});




}
/// @nodoc
class __$DecayConfigDtoCopyWithImpl<$Res>
    implements _$DecayConfigDtoCopyWith<$Res> {
  __$DecayConfigDtoCopyWithImpl(this._self, this._then);

  final _DecayConfigDto _self;
  final $Res Function(_DecayConfigDto) _then;

/// Create a copy of DecayConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hungerPerHour = null,Object? dirtinessPerHour = null,Object? boredomPerHour = null,}) {
  return _then(_DecayConfigDto(
hungerPerHour: null == hungerPerHour ? _self.hungerPerHour : hungerPerHour // ignore: cast_nullable_to_non_nullable
as double,dirtinessPerHour: null == dirtinessPerHour ? _self.dirtinessPerHour : dirtinessPerHour // ignore: cast_nullable_to_non_nullable
as double,boredomPerHour: null == boredomPerHour ? _self.boredomPerHour : boredomPerHour // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ThresholdsConfigDto {

 int get isHungry; int get isDirty; int get isBored; int get dirtinessRenderStart; int get hungerRenderStart; int get boredomRenderStart;
/// Create a copy of ThresholdsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThresholdsConfigDtoCopyWith<ThresholdsConfigDto> get copyWith => _$ThresholdsConfigDtoCopyWithImpl<ThresholdsConfigDto>(this as ThresholdsConfigDto, _$identity);

  /// Serializes this ThresholdsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThresholdsConfigDto&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isBored, isBored) || other.isBored == isBored)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.boredomRenderStart, boredomRenderStart) || other.boredomRenderStart == boredomRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isBored,dirtinessRenderStart,hungerRenderStart,boredomRenderStart);

@override
String toString() {
  return 'ThresholdsConfigDto(isHungry: $isHungry, isDirty: $isDirty, isBored: $isBored, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, boredomRenderStart: $boredomRenderStart)';
}


}

/// @nodoc
abstract mixin class $ThresholdsConfigDtoCopyWith<$Res>  {
  factory $ThresholdsConfigDtoCopyWith(ThresholdsConfigDto value, $Res Function(ThresholdsConfigDto) _then) = _$ThresholdsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int isHungry, int isDirty, int isBored, int dirtinessRenderStart, int hungerRenderStart, int boredomRenderStart
});




}
/// @nodoc
class _$ThresholdsConfigDtoCopyWithImpl<$Res>
    implements $ThresholdsConfigDtoCopyWith<$Res> {
  _$ThresholdsConfigDtoCopyWithImpl(this._self, this._then);

  final ThresholdsConfigDto _self;
  final $Res Function(ThresholdsConfigDto) _then;

/// Create a copy of ThresholdsConfigDto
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


/// Adds pattern-matching-related methods to [ThresholdsConfigDto].
extension ThresholdsConfigDtoPatterns on ThresholdsConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThresholdsConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThresholdsConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThresholdsConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _ThresholdsConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThresholdsConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _ThresholdsConfigDto() when $default != null:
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
case _ThresholdsConfigDto() when $default != null:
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
case _ThresholdsConfigDto():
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
case _ThresholdsConfigDto() when $default != null:
return $default(_that.isHungry,_that.isDirty,_that.isBored,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.boredomRenderStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThresholdsConfigDto implements ThresholdsConfigDto {
  const _ThresholdsConfigDto({this.isHungry = 60, this.isDirty = 60, this.isBored = 60, this.dirtinessRenderStart = 35, this.hungerRenderStart = 55, this.boredomRenderStart = 60});
  factory _ThresholdsConfigDto.fromJson(Map<String, dynamic> json) => _$ThresholdsConfigDtoFromJson(json);

@override@JsonKey() final  int isHungry;
@override@JsonKey() final  int isDirty;
@override@JsonKey() final  int isBored;
@override@JsonKey() final  int dirtinessRenderStart;
@override@JsonKey() final  int hungerRenderStart;
@override@JsonKey() final  int boredomRenderStart;

/// Create a copy of ThresholdsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThresholdsConfigDtoCopyWith<_ThresholdsConfigDto> get copyWith => __$ThresholdsConfigDtoCopyWithImpl<_ThresholdsConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ThresholdsConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThresholdsConfigDto&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isBored, isBored) || other.isBored == isBored)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.boredomRenderStart, boredomRenderStart) || other.boredomRenderStart == boredomRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isBored,dirtinessRenderStart,hungerRenderStart,boredomRenderStart);

@override
String toString() {
  return 'ThresholdsConfigDto(isHungry: $isHungry, isDirty: $isDirty, isBored: $isBored, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, boredomRenderStart: $boredomRenderStart)';
}


}

/// @nodoc
abstract mixin class _$ThresholdsConfigDtoCopyWith<$Res> implements $ThresholdsConfigDtoCopyWith<$Res> {
  factory _$ThresholdsConfigDtoCopyWith(_ThresholdsConfigDto value, $Res Function(_ThresholdsConfigDto) _then) = __$ThresholdsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int isHungry, int isDirty, int isBored, int dirtinessRenderStart, int hungerRenderStart, int boredomRenderStart
});




}
/// @nodoc
class __$ThresholdsConfigDtoCopyWithImpl<$Res>
    implements _$ThresholdsConfigDtoCopyWith<$Res> {
  __$ThresholdsConfigDtoCopyWithImpl(this._self, this._then);

  final _ThresholdsConfigDto _self;
  final $Res Function(_ThresholdsConfigDto) _then;

/// Create a copy of ThresholdsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isHungry = null,Object? isDirty = null,Object? isBored = null,Object? dirtinessRenderStart = null,Object? hungerRenderStart = null,Object? boredomRenderStart = null,}) {
  return _then(_ThresholdsConfigDto(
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
mixin _$LimitsConfigDto {

 int get min; int get max; int get maxProgressHours;
/// Create a copy of LimitsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LimitsConfigDtoCopyWith<LimitsConfigDto> get copyWith => _$LimitsConfigDtoCopyWithImpl<LimitsConfigDto>(this as LimitsConfigDto, _$identity);

  /// Serializes this LimitsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LimitsConfigDto&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,maxProgressHours);

@override
String toString() {
  return 'LimitsConfigDto(min: $min, max: $max, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class $LimitsConfigDtoCopyWith<$Res>  {
  factory $LimitsConfigDtoCopyWith(LimitsConfigDto value, $Res Function(LimitsConfigDto) _then) = _$LimitsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int min, int max, int maxProgressHours
});




}
/// @nodoc
class _$LimitsConfigDtoCopyWithImpl<$Res>
    implements $LimitsConfigDtoCopyWith<$Res> {
  _$LimitsConfigDtoCopyWithImpl(this._self, this._then);

  final LimitsConfigDto _self;
  final $Res Function(LimitsConfigDto) _then;

/// Create a copy of LimitsConfigDto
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


/// Adds pattern-matching-related methods to [LimitsConfigDto].
extension LimitsConfigDtoPatterns on LimitsConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LimitsConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LimitsConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LimitsConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _LimitsConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LimitsConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _LimitsConfigDto() when $default != null:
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
case _LimitsConfigDto() when $default != null:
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
case _LimitsConfigDto():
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
case _LimitsConfigDto() when $default != null:
return $default(_that.min,_that.max,_that.maxProgressHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LimitsConfigDto implements LimitsConfigDto {
  const _LimitsConfigDto({this.min = 0, this.max = 100, this.maxProgressHours = 24});
  factory _LimitsConfigDto.fromJson(Map<String, dynamic> json) => _$LimitsConfigDtoFromJson(json);

@override@JsonKey() final  int min;
@override@JsonKey() final  int max;
@override@JsonKey() final  int maxProgressHours;

/// Create a copy of LimitsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LimitsConfigDtoCopyWith<_LimitsConfigDto> get copyWith => __$LimitsConfigDtoCopyWithImpl<_LimitsConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LimitsConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LimitsConfigDto&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,maxProgressHours);

@override
String toString() {
  return 'LimitsConfigDto(min: $min, max: $max, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class _$LimitsConfigDtoCopyWith<$Res> implements $LimitsConfigDtoCopyWith<$Res> {
  factory _$LimitsConfigDtoCopyWith(_LimitsConfigDto value, $Res Function(_LimitsConfigDto) _then) = __$LimitsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int min, int max, int maxProgressHours
});




}
/// @nodoc
class __$LimitsConfigDtoCopyWithImpl<$Res>
    implements _$LimitsConfigDtoCopyWith<$Res> {
  __$LimitsConfigDtoCopyWithImpl(this._self, this._then);

  final _LimitsConfigDto _self;
  final $Res Function(_LimitsConfigDto) _then;

/// Create a copy of LimitsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,Object? maxProgressHours = null,}) {
  return _then(_LimitsConfigDto(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,maxProgressHours: null == maxProgressHours ? _self.maxProgressHours : maxProgressHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MinigameRewardsConfigDto {

 int get baseSoft; int get softPerScore; int get maxSoft;
/// Create a copy of MinigameRewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinigameRewardsConfigDtoCopyWith<MinigameRewardsConfigDto> get copyWith => _$MinigameRewardsConfigDtoCopyWithImpl<MinigameRewardsConfigDto>(this as MinigameRewardsConfigDto, _$identity);

  /// Serializes this MinigameRewardsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinigameRewardsConfigDto&&(identical(other.baseSoft, baseSoft) || other.baseSoft == baseSoft)&&(identical(other.softPerScore, softPerScore) || other.softPerScore == softPerScore)&&(identical(other.maxSoft, maxSoft) || other.maxSoft == maxSoft));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseSoft,softPerScore,maxSoft);

@override
String toString() {
  return 'MinigameRewardsConfigDto(baseSoft: $baseSoft, softPerScore: $softPerScore, maxSoft: $maxSoft)';
}


}

/// @nodoc
abstract mixin class $MinigameRewardsConfigDtoCopyWith<$Res>  {
  factory $MinigameRewardsConfigDtoCopyWith(MinigameRewardsConfigDto value, $Res Function(MinigameRewardsConfigDto) _then) = _$MinigameRewardsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int baseSoft, int softPerScore, int maxSoft
});




}
/// @nodoc
class _$MinigameRewardsConfigDtoCopyWithImpl<$Res>
    implements $MinigameRewardsConfigDtoCopyWith<$Res> {
  _$MinigameRewardsConfigDtoCopyWithImpl(this._self, this._then);

  final MinigameRewardsConfigDto _self;
  final $Res Function(MinigameRewardsConfigDto) _then;

/// Create a copy of MinigameRewardsConfigDto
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


/// Adds pattern-matching-related methods to [MinigameRewardsConfigDto].
extension MinigameRewardsConfigDtoPatterns on MinigameRewardsConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinigameRewardsConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinigameRewardsConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinigameRewardsConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _MinigameRewardsConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinigameRewardsConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _MinigameRewardsConfigDto() when $default != null:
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
case _MinigameRewardsConfigDto() when $default != null:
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
case _MinigameRewardsConfigDto():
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
case _MinigameRewardsConfigDto() when $default != null:
return $default(_that.baseSoft,_that.softPerScore,_that.maxSoft);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinigameRewardsConfigDto implements MinigameRewardsConfigDto {
  const _MinigameRewardsConfigDto({this.baseSoft = 10, this.softPerScore = 1, this.maxSoft = 200});
  factory _MinigameRewardsConfigDto.fromJson(Map<String, dynamic> json) => _$MinigameRewardsConfigDtoFromJson(json);

@override@JsonKey() final  int baseSoft;
@override@JsonKey() final  int softPerScore;
@override@JsonKey() final  int maxSoft;

/// Create a copy of MinigameRewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinigameRewardsConfigDtoCopyWith<_MinigameRewardsConfigDto> get copyWith => __$MinigameRewardsConfigDtoCopyWithImpl<_MinigameRewardsConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinigameRewardsConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinigameRewardsConfigDto&&(identical(other.baseSoft, baseSoft) || other.baseSoft == baseSoft)&&(identical(other.softPerScore, softPerScore) || other.softPerScore == softPerScore)&&(identical(other.maxSoft, maxSoft) || other.maxSoft == maxSoft));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseSoft,softPerScore,maxSoft);

@override
String toString() {
  return 'MinigameRewardsConfigDto(baseSoft: $baseSoft, softPerScore: $softPerScore, maxSoft: $maxSoft)';
}


}

/// @nodoc
abstract mixin class _$MinigameRewardsConfigDtoCopyWith<$Res> implements $MinigameRewardsConfigDtoCopyWith<$Res> {
  factory _$MinigameRewardsConfigDtoCopyWith(_MinigameRewardsConfigDto value, $Res Function(_MinigameRewardsConfigDto) _then) = __$MinigameRewardsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int baseSoft, int softPerScore, int maxSoft
});




}
/// @nodoc
class __$MinigameRewardsConfigDtoCopyWithImpl<$Res>
    implements _$MinigameRewardsConfigDtoCopyWith<$Res> {
  __$MinigameRewardsConfigDtoCopyWithImpl(this._self, this._then);

  final _MinigameRewardsConfigDto _self;
  final $Res Function(_MinigameRewardsConfigDto) _then;

/// Create a copy of MinigameRewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseSoft = null,Object? softPerScore = null,Object? maxSoft = null,}) {
  return _then(_MinigameRewardsConfigDto(
baseSoft: null == baseSoft ? _self.baseSoft : baseSoft // ignore: cast_nullable_to_non_nullable
as int,softPerScore: null == softPerScore ? _self.softPerScore : softPerScore // ignore: cast_nullable_to_non_nullable
as int,maxSoft: null == maxSoft ? _self.maxSoft : maxSoft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RewardsConfigDto {

 int get minigameBase; int get rewardedAdBase; MinigameRewardsConfigDto get minigame;
/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsConfigDtoCopyWith<RewardsConfigDto> get copyWith => _$RewardsConfigDtoCopyWithImpl<RewardsConfigDto>(this as RewardsConfigDto, _$identity);

  /// Serializes this RewardsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsConfigDto&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase)&&(identical(other.minigame, minigame) || other.minigame == minigame));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase,minigame);

@override
String toString() {
  return 'RewardsConfigDto(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase, minigame: $minigame)';
}


}

/// @nodoc
abstract mixin class $RewardsConfigDtoCopyWith<$Res>  {
  factory $RewardsConfigDtoCopyWith(RewardsConfigDto value, $Res Function(RewardsConfigDto) _then) = _$RewardsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int minigameBase, int rewardedAdBase, MinigameRewardsConfigDto minigame
});


$MinigameRewardsConfigDtoCopyWith<$Res> get minigame;

}
/// @nodoc
class _$RewardsConfigDtoCopyWithImpl<$Res>
    implements $RewardsConfigDtoCopyWith<$Res> {
  _$RewardsConfigDtoCopyWithImpl(this._self, this._then);

  final RewardsConfigDto _self;
  final $Res Function(RewardsConfigDto) _then;

/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,Object? minigame = null,}) {
  return _then(_self.copyWith(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,minigame: null == minigame ? _self.minigame : minigame // ignore: cast_nullable_to_non_nullable
as MinigameRewardsConfigDto,
  ));
}
/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MinigameRewardsConfigDtoCopyWith<$Res> get minigame {
  
  return $MinigameRewardsConfigDtoCopyWith<$Res>(_self.minigame, (value) {
    return _then(_self.copyWith(minigame: value));
  });
}
}


/// Adds pattern-matching-related methods to [RewardsConfigDto].
extension RewardsConfigDtoPatterns on RewardsConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardsConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardsConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardsConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _RewardsConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardsConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _RewardsConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase,  MinigameRewardsConfigDto minigame)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsConfigDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase,  MinigameRewardsConfigDto minigame)  $default,) {final _that = this;
switch (_that) {
case _RewardsConfigDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minigameBase,  int rewardedAdBase,  MinigameRewardsConfigDto minigame)?  $default,) {final _that = this;
switch (_that) {
case _RewardsConfigDto() when $default != null:
return $default(_that.minigameBase,_that.rewardedAdBase,_that.minigame);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardsConfigDto implements RewardsConfigDto {
  const _RewardsConfigDto({this.minigameBase = 10, this.rewardedAdBase = 25, this.minigame = const MinigameRewardsConfigDto()});
  factory _RewardsConfigDto.fromJson(Map<String, dynamic> json) => _$RewardsConfigDtoFromJson(json);

@override@JsonKey() final  int minigameBase;
@override@JsonKey() final  int rewardedAdBase;
@override@JsonKey() final  MinigameRewardsConfigDto minigame;

/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardsConfigDtoCopyWith<_RewardsConfigDto> get copyWith => __$RewardsConfigDtoCopyWithImpl<_RewardsConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardsConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsConfigDto&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase)&&(identical(other.minigame, minigame) || other.minigame == minigame));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase,minigame);

@override
String toString() {
  return 'RewardsConfigDto(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase, minigame: $minigame)';
}


}

/// @nodoc
abstract mixin class _$RewardsConfigDtoCopyWith<$Res> implements $RewardsConfigDtoCopyWith<$Res> {
  factory _$RewardsConfigDtoCopyWith(_RewardsConfigDto value, $Res Function(_RewardsConfigDto) _then) = __$RewardsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int minigameBase, int rewardedAdBase, MinigameRewardsConfigDto minigame
});


@override $MinigameRewardsConfigDtoCopyWith<$Res> get minigame;

}
/// @nodoc
class __$RewardsConfigDtoCopyWithImpl<$Res>
    implements _$RewardsConfigDtoCopyWith<$Res> {
  __$RewardsConfigDtoCopyWithImpl(this._self, this._then);

  final _RewardsConfigDto _self;
  final $Res Function(_RewardsConfigDto) _then;

/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,Object? minigame = null,}) {
  return _then(_RewardsConfigDto(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,minigame: null == minigame ? _self.minigame : minigame // ignore: cast_nullable_to_non_nullable
as MinigameRewardsConfigDto,
  ));
}

/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MinigameRewardsConfigDtoCopyWith<$Res> get minigame {
  
  return $MinigameRewardsConfigDtoCopyWith<$Res>(_self.minigame, (value) {
    return _then(_self.copyWith(minigame: value));
  });
}
}


/// @nodoc
mixin _$ShopItemDto {

 String get id; String get title; int get priceSoft;@AccessorySlotConverter() AccessorySlot get slot; String get accessoryKey; String? get assetPath;
/// Create a copy of ShopItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopItemDtoCopyWith<ShopItemDto> get copyWith => _$ShopItemDtoCopyWithImpl<ShopItemDto>(this as ShopItemDto, _$identity);

  /// Serializes this ShopItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.priceSoft, priceSoft) || other.priceSoft == priceSoft)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.accessoryKey, accessoryKey) || other.accessoryKey == accessoryKey)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,priceSoft,slot,accessoryKey,assetPath);

@override
String toString() {
  return 'ShopItemDto(id: $id, title: $title, priceSoft: $priceSoft, slot: $slot, accessoryKey: $accessoryKey, assetPath: $assetPath)';
}


}

/// @nodoc
abstract mixin class $ShopItemDtoCopyWith<$Res>  {
  factory $ShopItemDtoCopyWith(ShopItemDto value, $Res Function(ShopItemDto) _then) = _$ShopItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, int priceSoft,@AccessorySlotConverter() AccessorySlot slot, String accessoryKey, String? assetPath
});




}
/// @nodoc
class _$ShopItemDtoCopyWithImpl<$Res>
    implements $ShopItemDtoCopyWith<$Res> {
  _$ShopItemDtoCopyWithImpl(this._self, this._then);

  final ShopItemDto _self;
  final $Res Function(ShopItemDto) _then;

/// Create a copy of ShopItemDto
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


/// Adds pattern-matching-related methods to [ShopItemDto].
extension ShopItemDtoPatterns on ShopItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopItemDto value)  $default,){
final _that = this;
switch (_that) {
case _ShopItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShopItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int priceSoft, @AccessorySlotConverter()  AccessorySlot slot,  String accessoryKey,  String? assetPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopItemDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int priceSoft, @AccessorySlotConverter()  AccessorySlot slot,  String accessoryKey,  String? assetPath)  $default,) {final _that = this;
switch (_that) {
case _ShopItemDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int priceSoft, @AccessorySlotConverter()  AccessorySlot slot,  String accessoryKey,  String? assetPath)?  $default,) {final _that = this;
switch (_that) {
case _ShopItemDto() when $default != null:
return $default(_that.id,_that.title,_that.priceSoft,_that.slot,_that.accessoryKey,_that.assetPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopItemDto implements ShopItemDto {
  const _ShopItemDto({required this.id, required this.title, required this.priceSoft, @AccessorySlotConverter() required this.slot, required this.accessoryKey, this.assetPath});
  factory _ShopItemDto.fromJson(Map<String, dynamic> json) => _$ShopItemDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  int priceSoft;
@override@AccessorySlotConverter() final  AccessorySlot slot;
@override final  String accessoryKey;
@override final  String? assetPath;

/// Create a copy of ShopItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopItemDtoCopyWith<_ShopItemDto> get copyWith => __$ShopItemDtoCopyWithImpl<_ShopItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.priceSoft, priceSoft) || other.priceSoft == priceSoft)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.accessoryKey, accessoryKey) || other.accessoryKey == accessoryKey)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,priceSoft,slot,accessoryKey,assetPath);

@override
String toString() {
  return 'ShopItemDto(id: $id, title: $title, priceSoft: $priceSoft, slot: $slot, accessoryKey: $accessoryKey, assetPath: $assetPath)';
}


}

/// @nodoc
abstract mixin class _$ShopItemDtoCopyWith<$Res> implements $ShopItemDtoCopyWith<$Res> {
  factory _$ShopItemDtoCopyWith(_ShopItemDto value, $Res Function(_ShopItemDto) _then) = __$ShopItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int priceSoft,@AccessorySlotConverter() AccessorySlot slot, String accessoryKey, String? assetPath
});




}
/// @nodoc
class __$ShopItemDtoCopyWithImpl<$Res>
    implements _$ShopItemDtoCopyWith<$Res> {
  __$ShopItemDtoCopyWithImpl(this._self, this._then);

  final _ShopItemDto _self;
  final $Res Function(_ShopItemDto) _then;

/// Create a copy of ShopItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? priceSoft = null,Object? slot = null,Object? accessoryKey = null,Object? assetPath = freezed,}) {
  return _then(_ShopItemDto(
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
mixin _$ShopConfigDto {

 List<ShopItemDto> get items;
/// Create a copy of ShopConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopConfigDtoCopyWith<ShopConfigDto> get copyWith => _$ShopConfigDtoCopyWithImpl<ShopConfigDto>(this as ShopConfigDto, _$identity);

  /// Serializes this ShopConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopConfigDto&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ShopConfigDto(items: $items)';
}


}

/// @nodoc
abstract mixin class $ShopConfigDtoCopyWith<$Res>  {
  factory $ShopConfigDtoCopyWith(ShopConfigDto value, $Res Function(ShopConfigDto) _then) = _$ShopConfigDtoCopyWithImpl;
@useResult
$Res call({
 List<ShopItemDto> items
});




}
/// @nodoc
class _$ShopConfigDtoCopyWithImpl<$Res>
    implements $ShopConfigDtoCopyWith<$Res> {
  _$ShopConfigDtoCopyWithImpl(this._self, this._then);

  final ShopConfigDto _self;
  final $Res Function(ShopConfigDto) _then;

/// Create a copy of ShopConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ShopItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopConfigDto].
extension ShopConfigDtoPatterns on ShopConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _ShopConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShopConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShopItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopConfigDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShopItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _ShopConfigDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShopItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _ShopConfigDto() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopConfigDto implements ShopConfigDto {
  const _ShopConfigDto({final  List<ShopItemDto> items = const []}): _items = items;
  factory _ShopConfigDto.fromJson(Map<String, dynamic> json) => _$ShopConfigDtoFromJson(json);

 final  List<ShopItemDto> _items;
@override@JsonKey() List<ShopItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ShopConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopConfigDtoCopyWith<_ShopConfigDto> get copyWith => __$ShopConfigDtoCopyWithImpl<_ShopConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopConfigDto&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ShopConfigDto(items: $items)';
}


}

/// @nodoc
abstract mixin class _$ShopConfigDtoCopyWith<$Res> implements $ShopConfigDtoCopyWith<$Res> {
  factory _$ShopConfigDtoCopyWith(_ShopConfigDto value, $Res Function(_ShopConfigDto) _then) = __$ShopConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 List<ShopItemDto> items
});




}
/// @nodoc
class __$ShopConfigDtoCopyWithImpl<$Res>
    implements _$ShopConfigDtoCopyWith<$Res> {
  __$ShopConfigDtoCopyWithImpl(this._self, this._then);

  final _ShopConfigDto _self;
  final $Res Function(_ShopConfigDto) _then;

/// Create a copy of ShopConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_ShopConfigDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ShopItemDto>,
  ));
}


}


/// @nodoc
mixin _$ActionConfigDto {

 int get deltaHunger; int get deltaDirtiness; int get deltaBoredom;
/// Create a copy of ActionConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<ActionConfigDto> get copyWith => _$ActionConfigDtoCopyWithImpl<ActionConfigDto>(this as ActionConfigDto, _$identity);

  /// Serializes this ActionConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionConfigDto&&(identical(other.deltaHunger, deltaHunger) || other.deltaHunger == deltaHunger)&&(identical(other.deltaDirtiness, deltaDirtiness) || other.deltaDirtiness == deltaDirtiness)&&(identical(other.deltaBoredom, deltaBoredom) || other.deltaBoredom == deltaBoredom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deltaHunger,deltaDirtiness,deltaBoredom);

@override
String toString() {
  return 'ActionConfigDto(deltaHunger: $deltaHunger, deltaDirtiness: $deltaDirtiness, deltaBoredom: $deltaBoredom)';
}


}

/// @nodoc
abstract mixin class $ActionConfigDtoCopyWith<$Res>  {
  factory $ActionConfigDtoCopyWith(ActionConfigDto value, $Res Function(ActionConfigDto) _then) = _$ActionConfigDtoCopyWithImpl;
@useResult
$Res call({
 int deltaHunger, int deltaDirtiness, int deltaBoredom
});




}
/// @nodoc
class _$ActionConfigDtoCopyWithImpl<$Res>
    implements $ActionConfigDtoCopyWith<$Res> {
  _$ActionConfigDtoCopyWithImpl(this._self, this._then);

  final ActionConfigDto _self;
  final $Res Function(ActionConfigDto) _then;

/// Create a copy of ActionConfigDto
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


/// Adds pattern-matching-related methods to [ActionConfigDto].
extension ActionConfigDtoPatterns on ActionConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _ActionConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _ActionConfigDto() when $default != null:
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
case _ActionConfigDto() when $default != null:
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
case _ActionConfigDto():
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
case _ActionConfigDto() when $default != null:
return $default(_that.deltaHunger,_that.deltaDirtiness,_that.deltaBoredom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionConfigDto implements ActionConfigDto {
  const _ActionConfigDto({this.deltaHunger = 0, this.deltaDirtiness = 0, this.deltaBoredom = 0});
  factory _ActionConfigDto.fromJson(Map<String, dynamic> json) => _$ActionConfigDtoFromJson(json);

@override@JsonKey() final  int deltaHunger;
@override@JsonKey() final  int deltaDirtiness;
@override@JsonKey() final  int deltaBoredom;

/// Create a copy of ActionConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionConfigDtoCopyWith<_ActionConfigDto> get copyWith => __$ActionConfigDtoCopyWithImpl<_ActionConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionConfigDto&&(identical(other.deltaHunger, deltaHunger) || other.deltaHunger == deltaHunger)&&(identical(other.deltaDirtiness, deltaDirtiness) || other.deltaDirtiness == deltaDirtiness)&&(identical(other.deltaBoredom, deltaBoredom) || other.deltaBoredom == deltaBoredom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deltaHunger,deltaDirtiness,deltaBoredom);

@override
String toString() {
  return 'ActionConfigDto(deltaHunger: $deltaHunger, deltaDirtiness: $deltaDirtiness, deltaBoredom: $deltaBoredom)';
}


}

/// @nodoc
abstract mixin class _$ActionConfigDtoCopyWith<$Res> implements $ActionConfigDtoCopyWith<$Res> {
  factory _$ActionConfigDtoCopyWith(_ActionConfigDto value, $Res Function(_ActionConfigDto) _then) = __$ActionConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int deltaHunger, int deltaDirtiness, int deltaBoredom
});




}
/// @nodoc
class __$ActionConfigDtoCopyWithImpl<$Res>
    implements _$ActionConfigDtoCopyWith<$Res> {
  __$ActionConfigDtoCopyWithImpl(this._self, this._then);

  final _ActionConfigDto _self;
  final $Res Function(_ActionConfigDto) _then;

/// Create a copy of ActionConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deltaHunger = null,Object? deltaDirtiness = null,Object? deltaBoredom = null,}) {
  return _then(_ActionConfigDto(
deltaHunger: null == deltaHunger ? _self.deltaHunger : deltaHunger // ignore: cast_nullable_to_non_nullable
as int,deltaDirtiness: null == deltaDirtiness ? _self.deltaDirtiness : deltaDirtiness // ignore: cast_nullable_to_non_nullable
as int,deltaBoredom: null == deltaBoredom ? _self.deltaBoredom : deltaBoredom // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ActionsConfigDto {

 ActionConfigDto get feed; ActionConfigDto get clean; ActionConfigDto get play;
/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionsConfigDtoCopyWith<ActionsConfigDto> get copyWith => _$ActionsConfigDtoCopyWithImpl<ActionsConfigDto>(this as ActionsConfigDto, _$identity);

  /// Serializes this ActionsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionsConfigDto&&(identical(other.feed, feed) || other.feed == feed)&&(identical(other.clean, clean) || other.clean == clean)&&(identical(other.play, play) || other.play == play));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,feed,clean,play);

@override
String toString() {
  return 'ActionsConfigDto(feed: $feed, clean: $clean, play: $play)';
}


}

/// @nodoc
abstract mixin class $ActionsConfigDtoCopyWith<$Res>  {
  factory $ActionsConfigDtoCopyWith(ActionsConfigDto value, $Res Function(ActionsConfigDto) _then) = _$ActionsConfigDtoCopyWithImpl;
@useResult
$Res call({
 ActionConfigDto feed, ActionConfigDto clean, ActionConfigDto play
});


$ActionConfigDtoCopyWith<$Res> get feed;$ActionConfigDtoCopyWith<$Res> get clean;$ActionConfigDtoCopyWith<$Res> get play;

}
/// @nodoc
class _$ActionsConfigDtoCopyWithImpl<$Res>
    implements $ActionsConfigDtoCopyWith<$Res> {
  _$ActionsConfigDtoCopyWithImpl(this._self, this._then);

  final ActionsConfigDto _self;
  final $Res Function(ActionsConfigDto) _then;

/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? feed = null,Object? clean = null,Object? play = null,}) {
  return _then(_self.copyWith(
feed: null == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as ActionConfigDto,clean: null == clean ? _self.clean : clean // ignore: cast_nullable_to_non_nullable
as ActionConfigDto,play: null == play ? _self.play : play // ignore: cast_nullable_to_non_nullable
as ActionConfigDto,
  ));
}
/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<$Res> get feed {
  
  return $ActionConfigDtoCopyWith<$Res>(_self.feed, (value) {
    return _then(_self.copyWith(feed: value));
  });
}/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<$Res> get clean {
  
  return $ActionConfigDtoCopyWith<$Res>(_self.clean, (value) {
    return _then(_self.copyWith(clean: value));
  });
}/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<$Res> get play {
  
  return $ActionConfigDtoCopyWith<$Res>(_self.play, (value) {
    return _then(_self.copyWith(play: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionsConfigDto].
extension ActionsConfigDtoPatterns on ActionsConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionsConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionsConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionsConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _ActionsConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionsConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _ActionsConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ActionConfigDto feed,  ActionConfigDto clean,  ActionConfigDto play)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionsConfigDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ActionConfigDto feed,  ActionConfigDto clean,  ActionConfigDto play)  $default,) {final _that = this;
switch (_that) {
case _ActionsConfigDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ActionConfigDto feed,  ActionConfigDto clean,  ActionConfigDto play)?  $default,) {final _that = this;
switch (_that) {
case _ActionsConfigDto() when $default != null:
return $default(_that.feed,_that.clean,_that.play);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionsConfigDto implements ActionsConfigDto {
  const _ActionsConfigDto({required this.feed, required this.clean, required this.play});
  factory _ActionsConfigDto.fromJson(Map<String, dynamic> json) => _$ActionsConfigDtoFromJson(json);

@override final  ActionConfigDto feed;
@override final  ActionConfigDto clean;
@override final  ActionConfigDto play;

/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionsConfigDtoCopyWith<_ActionsConfigDto> get copyWith => __$ActionsConfigDtoCopyWithImpl<_ActionsConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionsConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionsConfigDto&&(identical(other.feed, feed) || other.feed == feed)&&(identical(other.clean, clean) || other.clean == clean)&&(identical(other.play, play) || other.play == play));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,feed,clean,play);

@override
String toString() {
  return 'ActionsConfigDto(feed: $feed, clean: $clean, play: $play)';
}


}

/// @nodoc
abstract mixin class _$ActionsConfigDtoCopyWith<$Res> implements $ActionsConfigDtoCopyWith<$Res> {
  factory _$ActionsConfigDtoCopyWith(_ActionsConfigDto value, $Res Function(_ActionsConfigDto) _then) = __$ActionsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 ActionConfigDto feed, ActionConfigDto clean, ActionConfigDto play
});


@override $ActionConfigDtoCopyWith<$Res> get feed;@override $ActionConfigDtoCopyWith<$Res> get clean;@override $ActionConfigDtoCopyWith<$Res> get play;

}
/// @nodoc
class __$ActionsConfigDtoCopyWithImpl<$Res>
    implements _$ActionsConfigDtoCopyWith<$Res> {
  __$ActionsConfigDtoCopyWithImpl(this._self, this._then);

  final _ActionsConfigDto _self;
  final $Res Function(_ActionsConfigDto) _then;

/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? feed = null,Object? clean = null,Object? play = null,}) {
  return _then(_ActionsConfigDto(
feed: null == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as ActionConfigDto,clean: null == clean ? _self.clean : clean // ignore: cast_nullable_to_non_nullable
as ActionConfigDto,play: null == play ? _self.play : play // ignore: cast_nullable_to_non_nullable
as ActionConfigDto,
  ));
}

/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<$Res> get feed {
  
  return $ActionConfigDtoCopyWith<$Res>(_self.feed, (value) {
    return _then(_self.copyWith(feed: value));
  });
}/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<$Res> get clean {
  
  return $ActionConfigDtoCopyWith<$Res>(_self.clean, (value) {
    return _then(_self.copyWith(clean: value));
  });
}/// Create a copy of ActionsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionConfigDtoCopyWith<$Res> get play {
  
  return $ActionConfigDtoCopyWith<$Res>(_self.play, (value) {
    return _then(_self.copyWith(play: value));
  });
}
}

// dart format on
