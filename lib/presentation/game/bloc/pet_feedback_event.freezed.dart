// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_feedback_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetFeedbackEvent {

 String get id; DateTime get nowUtc; PetFeedbackSource get source; CareActionType? get actionType; int get hungerDelta; int get dirtinessDelta; int get boredomDelta; bool get hungerHitMin; bool get hungerHitMax; bool get dirtinessHitMin; bool get dirtinessHitMax; bool get boredomHitMin; bool get boredomHitMax; bool get hungryBecameTrue; bool get hungryBecameFalse; bool get dirtyBecameTrue; bool get dirtyBecameFalse; bool get boredBecameTrue; bool get boredBecameFalse;
/// Create a copy of PetFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetFeedbackEventCopyWith<PetFeedbackEvent> get copyWith => _$PetFeedbackEventCopyWithImpl<PetFeedbackEvent>(this as PetFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetFeedbackEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.source, source) || other.source == source)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.hungerDelta, hungerDelta) || other.hungerDelta == hungerDelta)&&(identical(other.dirtinessDelta, dirtinessDelta) || other.dirtinessDelta == dirtinessDelta)&&(identical(other.boredomDelta, boredomDelta) || other.boredomDelta == boredomDelta)&&(identical(other.hungerHitMin, hungerHitMin) || other.hungerHitMin == hungerHitMin)&&(identical(other.hungerHitMax, hungerHitMax) || other.hungerHitMax == hungerHitMax)&&(identical(other.dirtinessHitMin, dirtinessHitMin) || other.dirtinessHitMin == dirtinessHitMin)&&(identical(other.dirtinessHitMax, dirtinessHitMax) || other.dirtinessHitMax == dirtinessHitMax)&&(identical(other.boredomHitMin, boredomHitMin) || other.boredomHitMin == boredomHitMin)&&(identical(other.boredomHitMax, boredomHitMax) || other.boredomHitMax == boredomHitMax)&&(identical(other.hungryBecameTrue, hungryBecameTrue) || other.hungryBecameTrue == hungryBecameTrue)&&(identical(other.hungryBecameFalse, hungryBecameFalse) || other.hungryBecameFalse == hungryBecameFalse)&&(identical(other.dirtyBecameTrue, dirtyBecameTrue) || other.dirtyBecameTrue == dirtyBecameTrue)&&(identical(other.dirtyBecameFalse, dirtyBecameFalse) || other.dirtyBecameFalse == dirtyBecameFalse)&&(identical(other.boredBecameTrue, boredBecameTrue) || other.boredBecameTrue == boredBecameTrue)&&(identical(other.boredBecameFalse, boredBecameFalse) || other.boredBecameFalse == boredBecameFalse));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,nowUtc,source,actionType,hungerDelta,dirtinessDelta,boredomDelta,hungerHitMin,hungerHitMax,dirtinessHitMin,dirtinessHitMax,boredomHitMin,boredomHitMax,hungryBecameTrue,hungryBecameFalse,dirtyBecameTrue,dirtyBecameFalse,boredBecameTrue,boredBecameFalse]);

@override
String toString() {
  return 'PetFeedbackEvent(id: $id, nowUtc: $nowUtc, source: $source, actionType: $actionType, hungerDelta: $hungerDelta, dirtinessDelta: $dirtinessDelta, boredomDelta: $boredomDelta, hungerHitMin: $hungerHitMin, hungerHitMax: $hungerHitMax, dirtinessHitMin: $dirtinessHitMin, dirtinessHitMax: $dirtinessHitMax, boredomHitMin: $boredomHitMin, boredomHitMax: $boredomHitMax, hungryBecameTrue: $hungryBecameTrue, hungryBecameFalse: $hungryBecameFalse, dirtyBecameTrue: $dirtyBecameTrue, dirtyBecameFalse: $dirtyBecameFalse, boredBecameTrue: $boredBecameTrue, boredBecameFalse: $boredBecameFalse)';
}


}

/// @nodoc
abstract mixin class $PetFeedbackEventCopyWith<$Res>  {
  factory $PetFeedbackEventCopyWith(PetFeedbackEvent value, $Res Function(PetFeedbackEvent) _then) = _$PetFeedbackEventCopyWithImpl;
@useResult
$Res call({
 String id, DateTime nowUtc, PetFeedbackSource source, CareActionType? actionType, int hungerDelta, int dirtinessDelta, int boredomDelta, bool hungerHitMin, bool hungerHitMax, bool dirtinessHitMin, bool dirtinessHitMax, bool boredomHitMin, bool boredomHitMax, bool hungryBecameTrue, bool hungryBecameFalse, bool dirtyBecameTrue, bool dirtyBecameFalse, bool boredBecameTrue, bool boredBecameFalse
});




}
/// @nodoc
class _$PetFeedbackEventCopyWithImpl<$Res>
    implements $PetFeedbackEventCopyWith<$Res> {
  _$PetFeedbackEventCopyWithImpl(this._self, this._then);

  final PetFeedbackEvent _self;
  final $Res Function(PetFeedbackEvent) _then;

/// Create a copy of PetFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nowUtc = null,Object? source = null,Object? actionType = freezed,Object? hungerDelta = null,Object? dirtinessDelta = null,Object? boredomDelta = null,Object? hungerHitMin = null,Object? hungerHitMax = null,Object? dirtinessHitMin = null,Object? dirtinessHitMax = null,Object? boredomHitMin = null,Object? boredomHitMax = null,Object? hungryBecameTrue = null,Object? hungryBecameFalse = null,Object? dirtyBecameTrue = null,Object? dirtyBecameFalse = null,Object? boredBecameTrue = null,Object? boredBecameFalse = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PetFeedbackSource,actionType: freezed == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as CareActionType?,hungerDelta: null == hungerDelta ? _self.hungerDelta : hungerDelta // ignore: cast_nullable_to_non_nullable
as int,dirtinessDelta: null == dirtinessDelta ? _self.dirtinessDelta : dirtinessDelta // ignore: cast_nullable_to_non_nullable
as int,boredomDelta: null == boredomDelta ? _self.boredomDelta : boredomDelta // ignore: cast_nullable_to_non_nullable
as int,hungerHitMin: null == hungerHitMin ? _self.hungerHitMin : hungerHitMin // ignore: cast_nullable_to_non_nullable
as bool,hungerHitMax: null == hungerHitMax ? _self.hungerHitMax : hungerHitMax // ignore: cast_nullable_to_non_nullable
as bool,dirtinessHitMin: null == dirtinessHitMin ? _self.dirtinessHitMin : dirtinessHitMin // ignore: cast_nullable_to_non_nullable
as bool,dirtinessHitMax: null == dirtinessHitMax ? _self.dirtinessHitMax : dirtinessHitMax // ignore: cast_nullable_to_non_nullable
as bool,boredomHitMin: null == boredomHitMin ? _self.boredomHitMin : boredomHitMin // ignore: cast_nullable_to_non_nullable
as bool,boredomHitMax: null == boredomHitMax ? _self.boredomHitMax : boredomHitMax // ignore: cast_nullable_to_non_nullable
as bool,hungryBecameTrue: null == hungryBecameTrue ? _self.hungryBecameTrue : hungryBecameTrue // ignore: cast_nullable_to_non_nullable
as bool,hungryBecameFalse: null == hungryBecameFalse ? _self.hungryBecameFalse : hungryBecameFalse // ignore: cast_nullable_to_non_nullable
as bool,dirtyBecameTrue: null == dirtyBecameTrue ? _self.dirtyBecameTrue : dirtyBecameTrue // ignore: cast_nullable_to_non_nullable
as bool,dirtyBecameFalse: null == dirtyBecameFalse ? _self.dirtyBecameFalse : dirtyBecameFalse // ignore: cast_nullable_to_non_nullable
as bool,boredBecameTrue: null == boredBecameTrue ? _self.boredBecameTrue : boredBecameTrue // ignore: cast_nullable_to_non_nullable
as bool,boredBecameFalse: null == boredBecameFalse ? _self.boredBecameFalse : boredBecameFalse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PetFeedbackEvent].
extension PetFeedbackEventPatterns on PetFeedbackEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetFeedbackEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetFeedbackEvent value)  $default,){
final _that = this;
switch (_that) {
case _PetFeedbackEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetFeedbackEvent value)?  $default,){
final _that = this;
switch (_that) {
case _PetFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime nowUtc,  PetFeedbackSource source,  CareActionType? actionType,  int hungerDelta,  int dirtinessDelta,  int boredomDelta,  bool hungerHitMin,  bool hungerHitMax,  bool dirtinessHitMin,  bool dirtinessHitMax,  bool boredomHitMin,  bool boredomHitMax,  bool hungryBecameTrue,  bool hungryBecameFalse,  bool dirtyBecameTrue,  bool dirtyBecameFalse,  bool boredBecameTrue,  bool boredBecameFalse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetFeedbackEvent() when $default != null:
return $default(_that.id,_that.nowUtc,_that.source,_that.actionType,_that.hungerDelta,_that.dirtinessDelta,_that.boredomDelta,_that.hungerHitMin,_that.hungerHitMax,_that.dirtinessHitMin,_that.dirtinessHitMax,_that.boredomHitMin,_that.boredomHitMax,_that.hungryBecameTrue,_that.hungryBecameFalse,_that.dirtyBecameTrue,_that.dirtyBecameFalse,_that.boredBecameTrue,_that.boredBecameFalse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime nowUtc,  PetFeedbackSource source,  CareActionType? actionType,  int hungerDelta,  int dirtinessDelta,  int boredomDelta,  bool hungerHitMin,  bool hungerHitMax,  bool dirtinessHitMin,  bool dirtinessHitMax,  bool boredomHitMin,  bool boredomHitMax,  bool hungryBecameTrue,  bool hungryBecameFalse,  bool dirtyBecameTrue,  bool dirtyBecameFalse,  bool boredBecameTrue,  bool boredBecameFalse)  $default,) {final _that = this;
switch (_that) {
case _PetFeedbackEvent():
return $default(_that.id,_that.nowUtc,_that.source,_that.actionType,_that.hungerDelta,_that.dirtinessDelta,_that.boredomDelta,_that.hungerHitMin,_that.hungerHitMax,_that.dirtinessHitMin,_that.dirtinessHitMax,_that.boredomHitMin,_that.boredomHitMax,_that.hungryBecameTrue,_that.hungryBecameFalse,_that.dirtyBecameTrue,_that.dirtyBecameFalse,_that.boredBecameTrue,_that.boredBecameFalse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime nowUtc,  PetFeedbackSource source,  CareActionType? actionType,  int hungerDelta,  int dirtinessDelta,  int boredomDelta,  bool hungerHitMin,  bool hungerHitMax,  bool dirtinessHitMin,  bool dirtinessHitMax,  bool boredomHitMin,  bool boredomHitMax,  bool hungryBecameTrue,  bool hungryBecameFalse,  bool dirtyBecameTrue,  bool dirtyBecameFalse,  bool boredBecameTrue,  bool boredBecameFalse)?  $default,) {final _that = this;
switch (_that) {
case _PetFeedbackEvent() when $default != null:
return $default(_that.id,_that.nowUtc,_that.source,_that.actionType,_that.hungerDelta,_that.dirtinessDelta,_that.boredomDelta,_that.hungerHitMin,_that.hungerHitMax,_that.dirtinessHitMin,_that.dirtinessHitMax,_that.boredomHitMin,_that.boredomHitMax,_that.hungryBecameTrue,_that.hungryBecameFalse,_that.dirtyBecameTrue,_that.dirtyBecameFalse,_that.boredBecameTrue,_that.boredBecameFalse);case _:
  return null;

}
}

}

/// @nodoc


class _PetFeedbackEvent implements PetFeedbackEvent {
  const _PetFeedbackEvent({required this.id, required this.nowUtc, required this.source, this.actionType, required this.hungerDelta, required this.dirtinessDelta, required this.boredomDelta, required this.hungerHitMin, required this.hungerHitMax, required this.dirtinessHitMin, required this.dirtinessHitMax, required this.boredomHitMin, required this.boredomHitMax, required this.hungryBecameTrue, required this.hungryBecameFalse, required this.dirtyBecameTrue, required this.dirtyBecameFalse, required this.boredBecameTrue, required this.boredBecameFalse});
  

@override final  String id;
@override final  DateTime nowUtc;
@override final  PetFeedbackSource source;
@override final  CareActionType? actionType;
@override final  int hungerDelta;
@override final  int dirtinessDelta;
@override final  int boredomDelta;
@override final  bool hungerHitMin;
@override final  bool hungerHitMax;
@override final  bool dirtinessHitMin;
@override final  bool dirtinessHitMax;
@override final  bool boredomHitMin;
@override final  bool boredomHitMax;
@override final  bool hungryBecameTrue;
@override final  bool hungryBecameFalse;
@override final  bool dirtyBecameTrue;
@override final  bool dirtyBecameFalse;
@override final  bool boredBecameTrue;
@override final  bool boredBecameFalse;

/// Create a copy of PetFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetFeedbackEventCopyWith<_PetFeedbackEvent> get copyWith => __$PetFeedbackEventCopyWithImpl<_PetFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetFeedbackEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.nowUtc, nowUtc) || other.nowUtc == nowUtc)&&(identical(other.source, source) || other.source == source)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.hungerDelta, hungerDelta) || other.hungerDelta == hungerDelta)&&(identical(other.dirtinessDelta, dirtinessDelta) || other.dirtinessDelta == dirtinessDelta)&&(identical(other.boredomDelta, boredomDelta) || other.boredomDelta == boredomDelta)&&(identical(other.hungerHitMin, hungerHitMin) || other.hungerHitMin == hungerHitMin)&&(identical(other.hungerHitMax, hungerHitMax) || other.hungerHitMax == hungerHitMax)&&(identical(other.dirtinessHitMin, dirtinessHitMin) || other.dirtinessHitMin == dirtinessHitMin)&&(identical(other.dirtinessHitMax, dirtinessHitMax) || other.dirtinessHitMax == dirtinessHitMax)&&(identical(other.boredomHitMin, boredomHitMin) || other.boredomHitMin == boredomHitMin)&&(identical(other.boredomHitMax, boredomHitMax) || other.boredomHitMax == boredomHitMax)&&(identical(other.hungryBecameTrue, hungryBecameTrue) || other.hungryBecameTrue == hungryBecameTrue)&&(identical(other.hungryBecameFalse, hungryBecameFalse) || other.hungryBecameFalse == hungryBecameFalse)&&(identical(other.dirtyBecameTrue, dirtyBecameTrue) || other.dirtyBecameTrue == dirtyBecameTrue)&&(identical(other.dirtyBecameFalse, dirtyBecameFalse) || other.dirtyBecameFalse == dirtyBecameFalse)&&(identical(other.boredBecameTrue, boredBecameTrue) || other.boredBecameTrue == boredBecameTrue)&&(identical(other.boredBecameFalse, boredBecameFalse) || other.boredBecameFalse == boredBecameFalse));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,nowUtc,source,actionType,hungerDelta,dirtinessDelta,boredomDelta,hungerHitMin,hungerHitMax,dirtinessHitMin,dirtinessHitMax,boredomHitMin,boredomHitMax,hungryBecameTrue,hungryBecameFalse,dirtyBecameTrue,dirtyBecameFalse,boredBecameTrue,boredBecameFalse]);

@override
String toString() {
  return 'PetFeedbackEvent(id: $id, nowUtc: $nowUtc, source: $source, actionType: $actionType, hungerDelta: $hungerDelta, dirtinessDelta: $dirtinessDelta, boredomDelta: $boredomDelta, hungerHitMin: $hungerHitMin, hungerHitMax: $hungerHitMax, dirtinessHitMin: $dirtinessHitMin, dirtinessHitMax: $dirtinessHitMax, boredomHitMin: $boredomHitMin, boredomHitMax: $boredomHitMax, hungryBecameTrue: $hungryBecameTrue, hungryBecameFalse: $hungryBecameFalse, dirtyBecameTrue: $dirtyBecameTrue, dirtyBecameFalse: $dirtyBecameFalse, boredBecameTrue: $boredBecameTrue, boredBecameFalse: $boredBecameFalse)';
}


}

/// @nodoc
abstract mixin class _$PetFeedbackEventCopyWith<$Res> implements $PetFeedbackEventCopyWith<$Res> {
  factory _$PetFeedbackEventCopyWith(_PetFeedbackEvent value, $Res Function(_PetFeedbackEvent) _then) = __$PetFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime nowUtc, PetFeedbackSource source, CareActionType? actionType, int hungerDelta, int dirtinessDelta, int boredomDelta, bool hungerHitMin, bool hungerHitMax, bool dirtinessHitMin, bool dirtinessHitMax, bool boredomHitMin, bool boredomHitMax, bool hungryBecameTrue, bool hungryBecameFalse, bool dirtyBecameTrue, bool dirtyBecameFalse, bool boredBecameTrue, bool boredBecameFalse
});




}
/// @nodoc
class __$PetFeedbackEventCopyWithImpl<$Res>
    implements _$PetFeedbackEventCopyWith<$Res> {
  __$PetFeedbackEventCopyWithImpl(this._self, this._then);

  final _PetFeedbackEvent _self;
  final $Res Function(_PetFeedbackEvent) _then;

/// Create a copy of PetFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nowUtc = null,Object? source = null,Object? actionType = freezed,Object? hungerDelta = null,Object? dirtinessDelta = null,Object? boredomDelta = null,Object? hungerHitMin = null,Object? hungerHitMax = null,Object? dirtinessHitMin = null,Object? dirtinessHitMax = null,Object? boredomHitMin = null,Object? boredomHitMax = null,Object? hungryBecameTrue = null,Object? hungryBecameFalse = null,Object? dirtyBecameTrue = null,Object? dirtyBecameFalse = null,Object? boredBecameTrue = null,Object? boredBecameFalse = null,}) {
  return _then(_PetFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nowUtc: null == nowUtc ? _self.nowUtc : nowUtc // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PetFeedbackSource,actionType: freezed == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as CareActionType?,hungerDelta: null == hungerDelta ? _self.hungerDelta : hungerDelta // ignore: cast_nullable_to_non_nullable
as int,dirtinessDelta: null == dirtinessDelta ? _self.dirtinessDelta : dirtinessDelta // ignore: cast_nullable_to_non_nullable
as int,boredomDelta: null == boredomDelta ? _self.boredomDelta : boredomDelta // ignore: cast_nullable_to_non_nullable
as int,hungerHitMin: null == hungerHitMin ? _self.hungerHitMin : hungerHitMin // ignore: cast_nullable_to_non_nullable
as bool,hungerHitMax: null == hungerHitMax ? _self.hungerHitMax : hungerHitMax // ignore: cast_nullable_to_non_nullable
as bool,dirtinessHitMin: null == dirtinessHitMin ? _self.dirtinessHitMin : dirtinessHitMin // ignore: cast_nullable_to_non_nullable
as bool,dirtinessHitMax: null == dirtinessHitMax ? _self.dirtinessHitMax : dirtinessHitMax // ignore: cast_nullable_to_non_nullable
as bool,boredomHitMin: null == boredomHitMin ? _self.boredomHitMin : boredomHitMin // ignore: cast_nullable_to_non_nullable
as bool,boredomHitMax: null == boredomHitMax ? _self.boredomHitMax : boredomHitMax // ignore: cast_nullable_to_non_nullable
as bool,hungryBecameTrue: null == hungryBecameTrue ? _self.hungryBecameTrue : hungryBecameTrue // ignore: cast_nullable_to_non_nullable
as bool,hungryBecameFalse: null == hungryBecameFalse ? _self.hungryBecameFalse : hungryBecameFalse // ignore: cast_nullable_to_non_nullable
as bool,dirtyBecameTrue: null == dirtyBecameTrue ? _self.dirtyBecameTrue : dirtyBecameTrue // ignore: cast_nullable_to_non_nullable
as bool,dirtyBecameFalse: null == dirtyBecameFalse ? _self.dirtyBecameFalse : dirtyBecameFalse // ignore: cast_nullable_to_non_nullable
as bool,boredBecameTrue: null == boredBecameTrue ? _self.boredBecameTrue : boredBecameTrue // ignore: cast_nullable_to_non_nullable
as bool,boredBecameFalse: null == boredBecameFalse ? _self.boredBecameFalse : boredBecameFalse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
