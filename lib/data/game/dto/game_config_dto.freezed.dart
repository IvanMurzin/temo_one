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

 DecayConfigDto get decay; ThresholdsConfigDto get thresholds; LimitsConfigDto get limits; RewardsConfigDto get rewards; ShopConfigDto get shop;
/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameConfigDtoCopyWith<GameConfigDto> get copyWith => _$GameConfigDtoCopyWithImpl<GameConfigDto>(this as GameConfigDto, _$identity);

  /// Serializes this GameConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameConfigDto&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop);

@override
String toString() {
  return 'GameConfigDto(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop)';
}


}

/// @nodoc
abstract mixin class $GameConfigDtoCopyWith<$Res>  {
  factory $GameConfigDtoCopyWith(GameConfigDto value, $Res Function(GameConfigDto) _then) = _$GameConfigDtoCopyWithImpl;
@useResult
$Res call({
 DecayConfigDto decay, ThresholdsConfigDto thresholds, LimitsConfigDto limits, RewardsConfigDto rewards, ShopConfigDto shop
});


$DecayConfigDtoCopyWith<$Res> get decay;$ThresholdsConfigDtoCopyWith<$Res> get thresholds;$LimitsConfigDtoCopyWith<$Res> get limits;$RewardsConfigDtoCopyWith<$Res> get rewards;$ShopConfigDtoCopyWith<$Res> get shop;

}
/// @nodoc
class _$GameConfigDtoCopyWithImpl<$Res>
    implements $GameConfigDtoCopyWith<$Res> {
  _$GameConfigDtoCopyWithImpl(this._self, this._then);

  final GameConfigDto _self;
  final $Res Function(GameConfigDto) _then;

/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,}) {
  return _then(_self.copyWith(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfigDto,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfigDto,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfigDto,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfigDto,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfigDto,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DecayConfigDto decay,  ThresholdsConfigDto thresholds,  LimitsConfigDto limits,  RewardsConfigDto rewards,  ShopConfigDto shop)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameConfigDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DecayConfigDto decay,  ThresholdsConfigDto thresholds,  LimitsConfigDto limits,  RewardsConfigDto rewards,  ShopConfigDto shop)  $default,) {final _that = this;
switch (_that) {
case _GameConfigDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DecayConfigDto decay,  ThresholdsConfigDto thresholds,  LimitsConfigDto limits,  RewardsConfigDto rewards,  ShopConfigDto shop)?  $default,) {final _that = this;
switch (_that) {
case _GameConfigDto() when $default != null:
return $default(_that.decay,_that.thresholds,_that.limits,_that.rewards,_that.shop);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameConfigDto implements GameConfigDto {
  const _GameConfigDto({required this.decay, required this.thresholds, required this.limits, required this.rewards, required this.shop});
  factory _GameConfigDto.fromJson(Map<String, dynamic> json) => _$GameConfigDtoFromJson(json);

@override final  DecayConfigDto decay;
@override final  ThresholdsConfigDto thresholds;
@override final  LimitsConfigDto limits;
@override final  RewardsConfigDto rewards;
@override final  ShopConfigDto shop;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameConfigDto&&(identical(other.decay, decay) || other.decay == decay)&&(identical(other.thresholds, thresholds) || other.thresholds == thresholds)&&(identical(other.limits, limits) || other.limits == limits)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.shop, shop) || other.shop == shop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,decay,thresholds,limits,rewards,shop);

@override
String toString() {
  return 'GameConfigDto(decay: $decay, thresholds: $thresholds, limits: $limits, rewards: $rewards, shop: $shop)';
}


}

/// @nodoc
abstract mixin class _$GameConfigDtoCopyWith<$Res> implements $GameConfigDtoCopyWith<$Res> {
  factory _$GameConfigDtoCopyWith(_GameConfigDto value, $Res Function(_GameConfigDto) _then) = __$GameConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 DecayConfigDto decay, ThresholdsConfigDto thresholds, LimitsConfigDto limits, RewardsConfigDto rewards, ShopConfigDto shop
});


@override $DecayConfigDtoCopyWith<$Res> get decay;@override $ThresholdsConfigDtoCopyWith<$Res> get thresholds;@override $LimitsConfigDtoCopyWith<$Res> get limits;@override $RewardsConfigDtoCopyWith<$Res> get rewards;@override $ShopConfigDtoCopyWith<$Res> get shop;

}
/// @nodoc
class __$GameConfigDtoCopyWithImpl<$Res>
    implements _$GameConfigDtoCopyWith<$Res> {
  __$GameConfigDtoCopyWithImpl(this._self, this._then);

  final _GameConfigDto _self;
  final $Res Function(_GameConfigDto) _then;

/// Create a copy of GameConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? decay = null,Object? thresholds = null,Object? limits = null,Object? rewards = null,Object? shop = null,}) {
  return _then(_GameConfigDto(
decay: null == decay ? _self.decay : decay // ignore: cast_nullable_to_non_nullable
as DecayConfigDto,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as ThresholdsConfigDto,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as LimitsConfigDto,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardsConfigDto,shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as ShopConfigDto,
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
}
}


/// @nodoc
mixin _$DecayConfigDto {

 double get hungerPerHour; double get dirtinessPerHour; double get sleepinessPerHour; double get happinessPerHour; double get energyPerHour;
/// Create a copy of DecayConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecayConfigDtoCopyWith<DecayConfigDto> get copyWith => _$DecayConfigDtoCopyWithImpl<DecayConfigDto>(this as DecayConfigDto, _$identity);

  /// Serializes this DecayConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecayConfigDto&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.sleepinessPerHour, sleepinessPerHour) || other.sleepinessPerHour == sleepinessPerHour)&&(identical(other.happinessPerHour, happinessPerHour) || other.happinessPerHour == happinessPerHour)&&(identical(other.energyPerHour, energyPerHour) || other.energyPerHour == energyPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,sleepinessPerHour,happinessPerHour,energyPerHour);

@override
String toString() {
  return 'DecayConfigDto(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, sleepinessPerHour: $sleepinessPerHour, happinessPerHour: $happinessPerHour, energyPerHour: $energyPerHour)';
}


}

/// @nodoc
abstract mixin class $DecayConfigDtoCopyWith<$Res>  {
  factory $DecayConfigDtoCopyWith(DecayConfigDto value, $Res Function(DecayConfigDto) _then) = _$DecayConfigDtoCopyWithImpl;
@useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double sleepinessPerHour, double happinessPerHour, double energyPerHour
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hungerPerHour,  double dirtinessPerHour,  double sleepinessPerHour,  double happinessPerHour,  double energyPerHour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DecayConfigDto() when $default != null:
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
case _DecayConfigDto():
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
case _DecayConfigDto() when $default != null:
return $default(_that.hungerPerHour,_that.dirtinessPerHour,_that.sleepinessPerHour,_that.happinessPerHour,_that.energyPerHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DecayConfigDto implements DecayConfigDto {
  const _DecayConfigDto({this.hungerPerHour = 5.0, this.dirtinessPerHour = 3.0, this.sleepinessPerHour = 4.0, this.happinessPerHour = 2.0, this.energyPerHour = 3.0});
  factory _DecayConfigDto.fromJson(Map<String, dynamic> json) => _$DecayConfigDtoFromJson(json);

@override@JsonKey() final  double hungerPerHour;
@override@JsonKey() final  double dirtinessPerHour;
@override@JsonKey() final  double sleepinessPerHour;
@override@JsonKey() final  double happinessPerHour;
@override@JsonKey() final  double energyPerHour;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DecayConfigDto&&(identical(other.hungerPerHour, hungerPerHour) || other.hungerPerHour == hungerPerHour)&&(identical(other.dirtinessPerHour, dirtinessPerHour) || other.dirtinessPerHour == dirtinessPerHour)&&(identical(other.sleepinessPerHour, sleepinessPerHour) || other.sleepinessPerHour == sleepinessPerHour)&&(identical(other.happinessPerHour, happinessPerHour) || other.happinessPerHour == happinessPerHour)&&(identical(other.energyPerHour, energyPerHour) || other.energyPerHour == energyPerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hungerPerHour,dirtinessPerHour,sleepinessPerHour,happinessPerHour,energyPerHour);

@override
String toString() {
  return 'DecayConfigDto(hungerPerHour: $hungerPerHour, dirtinessPerHour: $dirtinessPerHour, sleepinessPerHour: $sleepinessPerHour, happinessPerHour: $happinessPerHour, energyPerHour: $energyPerHour)';
}


}

/// @nodoc
abstract mixin class _$DecayConfigDtoCopyWith<$Res> implements $DecayConfigDtoCopyWith<$Res> {
  factory _$DecayConfigDtoCopyWith(_DecayConfigDto value, $Res Function(_DecayConfigDto) _then) = __$DecayConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 double hungerPerHour, double dirtinessPerHour, double sleepinessPerHour, double happinessPerHour, double energyPerHour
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
@override @pragma('vm:prefer-inline') $Res call({Object? hungerPerHour = null,Object? dirtinessPerHour = null,Object? sleepinessPerHour = null,Object? happinessPerHour = null,Object? energyPerHour = null,}) {
  return _then(_DecayConfigDto(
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
mixin _$ThresholdsConfigDto {

 int get isHungry; int get isDirty; int get isSleepy; int get dirtinessRenderStart; int get hungerRenderStart; int get sleepinessRenderStart;
/// Create a copy of ThresholdsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThresholdsConfigDtoCopyWith<ThresholdsConfigDto> get copyWith => _$ThresholdsConfigDtoCopyWithImpl<ThresholdsConfigDto>(this as ThresholdsConfigDto, _$identity);

  /// Serializes this ThresholdsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThresholdsConfigDto&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isSleepy, isSleepy) || other.isSleepy == isSleepy)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.sleepinessRenderStart, sleepinessRenderStart) || other.sleepinessRenderStart == sleepinessRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isSleepy,dirtinessRenderStart,hungerRenderStart,sleepinessRenderStart);

@override
String toString() {
  return 'ThresholdsConfigDto(isHungry: $isHungry, isDirty: $isDirty, isSleepy: $isSleepy, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, sleepinessRenderStart: $sleepinessRenderStart)';
}


}

/// @nodoc
abstract mixin class $ThresholdsConfigDtoCopyWith<$Res>  {
  factory $ThresholdsConfigDtoCopyWith(ThresholdsConfigDto value, $Res Function(ThresholdsConfigDto) _then) = _$ThresholdsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int isHungry, int isDirty, int isSleepy, int dirtinessRenderStart, int hungerRenderStart, int sleepinessRenderStart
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int isHungry,  int isDirty,  int isSleepy,  int dirtinessRenderStart,  int hungerRenderStart,  int sleepinessRenderStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThresholdsConfigDto() when $default != null:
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
case _ThresholdsConfigDto():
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
case _ThresholdsConfigDto() when $default != null:
return $default(_that.isHungry,_that.isDirty,_that.isSleepy,_that.dirtinessRenderStart,_that.hungerRenderStart,_that.sleepinessRenderStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThresholdsConfigDto implements ThresholdsConfigDto {
  const _ThresholdsConfigDto({this.isHungry = 60, this.isDirty = 60, this.isSleepy = 60, this.dirtinessRenderStart = 35, this.hungerRenderStart = 55, this.sleepinessRenderStart = 60});
  factory _ThresholdsConfigDto.fromJson(Map<String, dynamic> json) => _$ThresholdsConfigDtoFromJson(json);

@override@JsonKey() final  int isHungry;
@override@JsonKey() final  int isDirty;
@override@JsonKey() final  int isSleepy;
@override@JsonKey() final  int dirtinessRenderStart;
@override@JsonKey() final  int hungerRenderStart;
@override@JsonKey() final  int sleepinessRenderStart;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThresholdsConfigDto&&(identical(other.isHungry, isHungry) || other.isHungry == isHungry)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isSleepy, isSleepy) || other.isSleepy == isSleepy)&&(identical(other.dirtinessRenderStart, dirtinessRenderStart) || other.dirtinessRenderStart == dirtinessRenderStart)&&(identical(other.hungerRenderStart, hungerRenderStart) || other.hungerRenderStart == hungerRenderStart)&&(identical(other.sleepinessRenderStart, sleepinessRenderStart) || other.sleepinessRenderStart == sleepinessRenderStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isHungry,isDirty,isSleepy,dirtinessRenderStart,hungerRenderStart,sleepinessRenderStart);

@override
String toString() {
  return 'ThresholdsConfigDto(isHungry: $isHungry, isDirty: $isDirty, isSleepy: $isSleepy, dirtinessRenderStart: $dirtinessRenderStart, hungerRenderStart: $hungerRenderStart, sleepinessRenderStart: $sleepinessRenderStart)';
}


}

/// @nodoc
abstract mixin class _$ThresholdsConfigDtoCopyWith<$Res> implements $ThresholdsConfigDtoCopyWith<$Res> {
  factory _$ThresholdsConfigDtoCopyWith(_ThresholdsConfigDto value, $Res Function(_ThresholdsConfigDto) _then) = __$ThresholdsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int isHungry, int isDirty, int isSleepy, int dirtinessRenderStart, int hungerRenderStart, int sleepinessRenderStart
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
@override @pragma('vm:prefer-inline') $Res call({Object? isHungry = null,Object? isDirty = null,Object? isSleepy = null,Object? dirtinessRenderStart = null,Object? hungerRenderStart = null,Object? sleepinessRenderStart = null,}) {
  return _then(_ThresholdsConfigDto(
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
mixin _$LimitsConfigDto {

 int get min; int get max; int get defaultHappiness; int get defaultEnergy; int get maxProgressHours;
/// Create a copy of LimitsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LimitsConfigDtoCopyWith<LimitsConfigDto> get copyWith => _$LimitsConfigDtoCopyWithImpl<LimitsConfigDto>(this as LimitsConfigDto, _$identity);

  /// Serializes this LimitsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LimitsConfigDto&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.defaultHappiness, defaultHappiness) || other.defaultHappiness == defaultHappiness)&&(identical(other.defaultEnergy, defaultEnergy) || other.defaultEnergy == defaultEnergy)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,defaultHappiness,defaultEnergy,maxProgressHours);

@override
String toString() {
  return 'LimitsConfigDto(min: $min, max: $max, defaultHappiness: $defaultHappiness, defaultEnergy: $defaultEnergy, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class $LimitsConfigDtoCopyWith<$Res>  {
  factory $LimitsConfigDtoCopyWith(LimitsConfigDto value, $Res Function(LimitsConfigDto) _then) = _$LimitsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int min, int max, int defaultHappiness, int defaultEnergy, int maxProgressHours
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int min,  int max,  int defaultHappiness,  int defaultEnergy,  int maxProgressHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LimitsConfigDto() when $default != null:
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
case _LimitsConfigDto():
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
case _LimitsConfigDto() when $default != null:
return $default(_that.min,_that.max,_that.defaultHappiness,_that.defaultEnergy,_that.maxProgressHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LimitsConfigDto implements LimitsConfigDto {
  const _LimitsConfigDto({this.min = 0, this.max = 100, this.defaultHappiness = 80, this.defaultEnergy = 80, this.maxProgressHours = 24});
  factory _LimitsConfigDto.fromJson(Map<String, dynamic> json) => _$LimitsConfigDtoFromJson(json);

@override@JsonKey() final  int min;
@override@JsonKey() final  int max;
@override@JsonKey() final  int defaultHappiness;
@override@JsonKey() final  int defaultEnergy;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LimitsConfigDto&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.defaultHappiness, defaultHappiness) || other.defaultHappiness == defaultHappiness)&&(identical(other.defaultEnergy, defaultEnergy) || other.defaultEnergy == defaultEnergy)&&(identical(other.maxProgressHours, maxProgressHours) || other.maxProgressHours == maxProgressHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max,defaultHappiness,defaultEnergy,maxProgressHours);

@override
String toString() {
  return 'LimitsConfigDto(min: $min, max: $max, defaultHappiness: $defaultHappiness, defaultEnergy: $defaultEnergy, maxProgressHours: $maxProgressHours)';
}


}

/// @nodoc
abstract mixin class _$LimitsConfigDtoCopyWith<$Res> implements $LimitsConfigDtoCopyWith<$Res> {
  factory _$LimitsConfigDtoCopyWith(_LimitsConfigDto value, $Res Function(_LimitsConfigDto) _then) = __$LimitsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int min, int max, int defaultHappiness, int defaultEnergy, int maxProgressHours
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
@override @pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,Object? defaultHappiness = null,Object? defaultEnergy = null,Object? maxProgressHours = null,}) {
  return _then(_LimitsConfigDto(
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
mixin _$RewardsConfigDto {

 int get minigameBase; int get rewardedAdBase;
/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsConfigDtoCopyWith<RewardsConfigDto> get copyWith => _$RewardsConfigDtoCopyWithImpl<RewardsConfigDto>(this as RewardsConfigDto, _$identity);

  /// Serializes this RewardsConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsConfigDto&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase);

@override
String toString() {
  return 'RewardsConfigDto(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase)';
}


}

/// @nodoc
abstract mixin class $RewardsConfigDtoCopyWith<$Res>  {
  factory $RewardsConfigDtoCopyWith(RewardsConfigDto value, $Res Function(RewardsConfigDto) _then) = _$RewardsConfigDtoCopyWithImpl;
@useResult
$Res call({
 int minigameBase, int rewardedAdBase
});




}
/// @nodoc
class _$RewardsConfigDtoCopyWithImpl<$Res>
    implements $RewardsConfigDtoCopyWith<$Res> {
  _$RewardsConfigDtoCopyWithImpl(this._self, this._then);

  final RewardsConfigDto _self;
  final $Res Function(RewardsConfigDto) _then;

/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,}) {
  return _then(_self.copyWith(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minigameBase,  int rewardedAdBase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsConfigDto() when $default != null:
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
case _RewardsConfigDto():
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
case _RewardsConfigDto() when $default != null:
return $default(_that.minigameBase,_that.rewardedAdBase);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardsConfigDto implements RewardsConfigDto {
  const _RewardsConfigDto({this.minigameBase = 10, this.rewardedAdBase = 25});
  factory _RewardsConfigDto.fromJson(Map<String, dynamic> json) => _$RewardsConfigDtoFromJson(json);

@override@JsonKey() final  int minigameBase;
@override@JsonKey() final  int rewardedAdBase;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsConfigDto&&(identical(other.minigameBase, minigameBase) || other.minigameBase == minigameBase)&&(identical(other.rewardedAdBase, rewardedAdBase) || other.rewardedAdBase == rewardedAdBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minigameBase,rewardedAdBase);

@override
String toString() {
  return 'RewardsConfigDto(minigameBase: $minigameBase, rewardedAdBase: $rewardedAdBase)';
}


}

/// @nodoc
abstract mixin class _$RewardsConfigDtoCopyWith<$Res> implements $RewardsConfigDtoCopyWith<$Res> {
  factory _$RewardsConfigDtoCopyWith(_RewardsConfigDto value, $Res Function(_RewardsConfigDto) _then) = __$RewardsConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 int minigameBase, int rewardedAdBase
});




}
/// @nodoc
class __$RewardsConfigDtoCopyWithImpl<$Res>
    implements _$RewardsConfigDtoCopyWith<$Res> {
  __$RewardsConfigDtoCopyWithImpl(this._self, this._then);

  final _RewardsConfigDto _self;
  final $Res Function(_RewardsConfigDto) _then;

/// Create a copy of RewardsConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minigameBase = null,Object? rewardedAdBase = null,}) {
  return _then(_RewardsConfigDto(
minigameBase: null == minigameBase ? _self.minigameBase : minigameBase // ignore: cast_nullable_to_non_nullable
as int,rewardedAdBase: null == rewardedAdBase ? _self.rewardedAdBase : rewardedAdBase // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ShopConfigDto {

 Map<String, int> get accessoryPrices;
/// Create a copy of ShopConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopConfigDtoCopyWith<ShopConfigDto> get copyWith => _$ShopConfigDtoCopyWithImpl<ShopConfigDto>(this as ShopConfigDto, _$identity);

  /// Serializes this ShopConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopConfigDto&&const DeepCollectionEquality().equals(other.accessoryPrices, accessoryPrices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(accessoryPrices));

@override
String toString() {
  return 'ShopConfigDto(accessoryPrices: $accessoryPrices)';
}


}

/// @nodoc
abstract mixin class $ShopConfigDtoCopyWith<$Res>  {
  factory $ShopConfigDtoCopyWith(ShopConfigDto value, $Res Function(ShopConfigDto) _then) = _$ShopConfigDtoCopyWithImpl;
@useResult
$Res call({
 Map<String, int> accessoryPrices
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
@pragma('vm:prefer-inline') @override $Res call({Object? accessoryPrices = null,}) {
  return _then(_self.copyWith(
accessoryPrices: null == accessoryPrices ? _self.accessoryPrices : accessoryPrices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, int> accessoryPrices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopConfigDto() when $default != null:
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
case _ShopConfigDto():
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
case _ShopConfigDto() when $default != null:
return $default(_that.accessoryPrices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopConfigDto implements ShopConfigDto {
  const _ShopConfigDto({final  Map<String, int> accessoryPrices = const {}}): _accessoryPrices = accessoryPrices;
  factory _ShopConfigDto.fromJson(Map<String, dynamic> json) => _$ShopConfigDtoFromJson(json);

 final  Map<String, int> _accessoryPrices;
@override@JsonKey() Map<String, int> get accessoryPrices {
  if (_accessoryPrices is EqualUnmodifiableMapView) return _accessoryPrices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_accessoryPrices);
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopConfigDto&&const DeepCollectionEquality().equals(other._accessoryPrices, _accessoryPrices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_accessoryPrices));

@override
String toString() {
  return 'ShopConfigDto(accessoryPrices: $accessoryPrices)';
}


}

/// @nodoc
abstract mixin class _$ShopConfigDtoCopyWith<$Res> implements $ShopConfigDtoCopyWith<$Res> {
  factory _$ShopConfigDtoCopyWith(_ShopConfigDto value, $Res Function(_ShopConfigDto) _then) = __$ShopConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 Map<String, int> accessoryPrices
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
@override @pragma('vm:prefer-inline') $Res call({Object? accessoryPrices = null,}) {
  return _then(_ShopConfigDto(
accessoryPrices: null == accessoryPrices ? _self._accessoryPrices : accessoryPrices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
