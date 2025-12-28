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
mixin _$GameCubitState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameCubitState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GameCubitState()';
}


}

/// @nodoc
class $GameCubitStateCopyWith<$Res>  {
$GameCubitStateCopyWith(GameCubitState _, $Res Function(GameCubitState) __);
}


/// Adds pattern-matching-related methods to [GameCubitState].
extension GameCubitStatePatterns on GameCubitState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Ready value)?  ready,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Ready value)  ready,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Ready():
return ready(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Ready value)?  ready,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( GameState gameState,  ProgressionReport? lastProgressionReport,  ActionReport? lastActionReport,  RewardReport? lastRewardReport,  StoreReport? lastStoreReport,  PetFeedbackEvent? lastPetFeedbackEvent)?  ready,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.gameState,_that.lastProgressionReport,_that.lastActionReport,_that.lastRewardReport,_that.lastStoreReport,_that.lastPetFeedbackEvent);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( GameState gameState,  ProgressionReport? lastProgressionReport,  ActionReport? lastActionReport,  RewardReport? lastRewardReport,  StoreReport? lastStoreReport,  PetFeedbackEvent? lastPetFeedbackEvent)  ready,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Ready():
return ready(_that.gameState,_that.lastProgressionReport,_that.lastActionReport,_that.lastRewardReport,_that.lastStoreReport,_that.lastPetFeedbackEvent);case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( GameState gameState,  ProgressionReport? lastProgressionReport,  ActionReport? lastActionReport,  RewardReport? lastRewardReport,  StoreReport? lastStoreReport,  PetFeedbackEvent? lastPetFeedbackEvent)?  ready,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.gameState,_that.lastProgressionReport,_that.lastActionReport,_that.lastRewardReport,_that.lastStoreReport,_that.lastPetFeedbackEvent);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements GameCubitState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GameCubitState.initial()';
}


}




/// @nodoc


class _Loading implements GameCubitState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GameCubitState.loading()';
}


}




/// @nodoc


class _Ready implements GameCubitState {
  const _Ready({required this.gameState, this.lastProgressionReport, this.lastActionReport, this.lastRewardReport, this.lastStoreReport, this.lastPetFeedbackEvent});
  

 final  GameState gameState;
 final  ProgressionReport? lastProgressionReport;
 final  ActionReport? lastActionReport;
 final  RewardReport? lastRewardReport;
 final  StoreReport? lastStoreReport;
 final  PetFeedbackEvent? lastPetFeedbackEvent;

/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.gameState, gameState) || other.gameState == gameState)&&(identical(other.lastProgressionReport, lastProgressionReport) || other.lastProgressionReport == lastProgressionReport)&&(identical(other.lastActionReport, lastActionReport) || other.lastActionReport == lastActionReport)&&(identical(other.lastRewardReport, lastRewardReport) || other.lastRewardReport == lastRewardReport)&&(identical(other.lastStoreReport, lastStoreReport) || other.lastStoreReport == lastStoreReport)&&(identical(other.lastPetFeedbackEvent, lastPetFeedbackEvent) || other.lastPetFeedbackEvent == lastPetFeedbackEvent));
}


@override
int get hashCode => Object.hash(runtimeType,gameState,lastProgressionReport,lastActionReport,lastRewardReport,lastStoreReport,lastPetFeedbackEvent);

@override
String toString() {
  return 'GameCubitState.ready(gameState: $gameState, lastProgressionReport: $lastProgressionReport, lastActionReport: $lastActionReport, lastRewardReport: $lastRewardReport, lastStoreReport: $lastStoreReport, lastPetFeedbackEvent: $lastPetFeedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $GameCubitStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 GameState gameState, ProgressionReport? lastProgressionReport, ActionReport? lastActionReport, RewardReport? lastRewardReport, StoreReport? lastStoreReport, PetFeedbackEvent? lastPetFeedbackEvent
});


$GameStateCopyWith<$Res> get gameState;$ProgressionReportCopyWith<$Res>? get lastProgressionReport;$ActionReportCopyWith<$Res>? get lastActionReport;$RewardReportCopyWith<$Res>? get lastRewardReport;$StoreReportCopyWith<$Res>? get lastStoreReport;$PetFeedbackEventCopyWith<$Res>? get lastPetFeedbackEvent;

}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameState = null,Object? lastProgressionReport = freezed,Object? lastActionReport = freezed,Object? lastRewardReport = freezed,Object? lastStoreReport = freezed,Object? lastPetFeedbackEvent = freezed,}) {
  return _then(_Ready(
gameState: null == gameState ? _self.gameState : gameState // ignore: cast_nullable_to_non_nullable
as GameState,lastProgressionReport: freezed == lastProgressionReport ? _self.lastProgressionReport : lastProgressionReport // ignore: cast_nullable_to_non_nullable
as ProgressionReport?,lastActionReport: freezed == lastActionReport ? _self.lastActionReport : lastActionReport // ignore: cast_nullable_to_non_nullable
as ActionReport?,lastRewardReport: freezed == lastRewardReport ? _self.lastRewardReport : lastRewardReport // ignore: cast_nullable_to_non_nullable
as RewardReport?,lastStoreReport: freezed == lastStoreReport ? _self.lastStoreReport : lastStoreReport // ignore: cast_nullable_to_non_nullable
as StoreReport?,lastPetFeedbackEvent: freezed == lastPetFeedbackEvent ? _self.lastPetFeedbackEvent : lastPetFeedbackEvent // ignore: cast_nullable_to_non_nullable
as PetFeedbackEvent?,
  ));
}

/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameStateCopyWith<$Res> get gameState {
  
  return $GameStateCopyWith<$Res>(_self.gameState, (value) {
    return _then(_self.copyWith(gameState: value));
  });
}/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressionReportCopyWith<$Res>? get lastProgressionReport {
    if (_self.lastProgressionReport == null) {
    return null;
  }

  return $ProgressionReportCopyWith<$Res>(_self.lastProgressionReport!, (value) {
    return _then(_self.copyWith(lastProgressionReport: value));
  });
}/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionReportCopyWith<$Res>? get lastActionReport {
    if (_self.lastActionReport == null) {
    return null;
  }

  return $ActionReportCopyWith<$Res>(_self.lastActionReport!, (value) {
    return _then(_self.copyWith(lastActionReport: value));
  });
}/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardReportCopyWith<$Res>? get lastRewardReport {
    if (_self.lastRewardReport == null) {
    return null;
  }

  return $RewardReportCopyWith<$Res>(_self.lastRewardReport!, (value) {
    return _then(_self.copyWith(lastRewardReport: value));
  });
}/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreReportCopyWith<$Res>? get lastStoreReport {
    if (_self.lastStoreReport == null) {
    return null;
  }

  return $StoreReportCopyWith<$Res>(_self.lastStoreReport!, (value) {
    return _then(_self.copyWith(lastStoreReport: value));
  });
}/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetFeedbackEventCopyWith<$Res>? get lastPetFeedbackEvent {
    if (_self.lastPetFeedbackEvent == null) {
    return null;
  }

  return $PetFeedbackEventCopyWith<$Res>(_self.lastPetFeedbackEvent!, (value) {
    return _then(_self.copyWith(lastPetFeedbackEvent: value));
  });
}
}

/// @nodoc


class _Error implements GameCubitState {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GameCubitState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $GameCubitStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of GameCubitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
