// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mini_game_outcome.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MiniGameOutcome {

 int get score; Duration get duration; bool get completed; int get collected;
/// Create a copy of MiniGameOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MiniGameOutcomeCopyWith<MiniGameOutcome> get copyWith => _$MiniGameOutcomeCopyWithImpl<MiniGameOutcome>(this as MiniGameOutcome, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MiniGameOutcome&&(identical(other.score, score) || other.score == score)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.collected, collected) || other.collected == collected));
}


@override
int get hashCode => Object.hash(runtimeType,score,duration,completed,collected);

@override
String toString() {
  return 'MiniGameOutcome(score: $score, duration: $duration, completed: $completed, collected: $collected)';
}


}

/// @nodoc
abstract mixin class $MiniGameOutcomeCopyWith<$Res>  {
  factory $MiniGameOutcomeCopyWith(MiniGameOutcome value, $Res Function(MiniGameOutcome) _then) = _$MiniGameOutcomeCopyWithImpl;
@useResult
$Res call({
 int score, Duration duration, bool completed, int collected
});




}
/// @nodoc
class _$MiniGameOutcomeCopyWithImpl<$Res>
    implements $MiniGameOutcomeCopyWith<$Res> {
  _$MiniGameOutcomeCopyWithImpl(this._self, this._then);

  final MiniGameOutcome _self;
  final $Res Function(MiniGameOutcome) _then;

/// Create a copy of MiniGameOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? duration = null,Object? completed = null,Object? collected = null,}) {
  return _then(_self.copyWith(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,collected: null == collected ? _self.collected : collected // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MiniGameOutcome].
extension MiniGameOutcomePatterns on MiniGameOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MiniGameOutcome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MiniGameOutcome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MiniGameOutcome value)  $default,){
final _that = this;
switch (_that) {
case _MiniGameOutcome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MiniGameOutcome value)?  $default,){
final _that = this;
switch (_that) {
case _MiniGameOutcome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int score,  Duration duration,  bool completed,  int collected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MiniGameOutcome() when $default != null:
return $default(_that.score,_that.duration,_that.completed,_that.collected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int score,  Duration duration,  bool completed,  int collected)  $default,) {final _that = this;
switch (_that) {
case _MiniGameOutcome():
return $default(_that.score,_that.duration,_that.completed,_that.collected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int score,  Duration duration,  bool completed,  int collected)?  $default,) {final _that = this;
switch (_that) {
case _MiniGameOutcome() when $default != null:
return $default(_that.score,_that.duration,_that.completed,_that.collected);case _:
  return null;

}
}

}

/// @nodoc


class _MiniGameOutcome extends MiniGameOutcome {
  const _MiniGameOutcome({required this.score, required this.duration, required this.completed, this.collected = 0}): super._();
  

@override final  int score;
@override final  Duration duration;
@override final  bool completed;
@override@JsonKey() final  int collected;

/// Create a copy of MiniGameOutcome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MiniGameOutcomeCopyWith<_MiniGameOutcome> get copyWith => __$MiniGameOutcomeCopyWithImpl<_MiniGameOutcome>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MiniGameOutcome&&(identical(other.score, score) || other.score == score)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.collected, collected) || other.collected == collected));
}


@override
int get hashCode => Object.hash(runtimeType,score,duration,completed,collected);

@override
String toString() {
  return 'MiniGameOutcome(score: $score, duration: $duration, completed: $completed, collected: $collected)';
}


}

/// @nodoc
abstract mixin class _$MiniGameOutcomeCopyWith<$Res> implements $MiniGameOutcomeCopyWith<$Res> {
  factory _$MiniGameOutcomeCopyWith(_MiniGameOutcome value, $Res Function(_MiniGameOutcome) _then) = __$MiniGameOutcomeCopyWithImpl;
@override @useResult
$Res call({
 int score, Duration duration, bool completed, int collected
});




}
/// @nodoc
class __$MiniGameOutcomeCopyWithImpl<$Res>
    implements _$MiniGameOutcomeCopyWith<$Res> {
  __$MiniGameOutcomeCopyWithImpl(this._self, this._then);

  final _MiniGameOutcome _self;
  final $Res Function(_MiniGameOutcome) _then;

/// Create a copy of MiniGameOutcome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? duration = null,Object? completed = null,Object? collected = null,}) {
  return _then(_MiniGameOutcome(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,collected: null == collected ? _self.collected : collected // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
