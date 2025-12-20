// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_lifecycle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetLifecycle {

 PetLifecycleStatus get status;/// When pet "away" (if away).
 DateTime? get awaySince;/// How many times returned (for balance/analytics later).
 int get returnsCount;
/// Create a copy of PetLifecycle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetLifecycleCopyWith<PetLifecycle> get copyWith => _$PetLifecycleCopyWithImpl<PetLifecycle>(this as PetLifecycle, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetLifecycle&&(identical(other.status, status) || other.status == status)&&(identical(other.awaySince, awaySince) || other.awaySince == awaySince)&&(identical(other.returnsCount, returnsCount) || other.returnsCount == returnsCount));
}


@override
int get hashCode => Object.hash(runtimeType,status,awaySince,returnsCount);

@override
String toString() {
  return 'PetLifecycle(status: $status, awaySince: $awaySince, returnsCount: $returnsCount)';
}


}

/// @nodoc
abstract mixin class $PetLifecycleCopyWith<$Res>  {
  factory $PetLifecycleCopyWith(PetLifecycle value, $Res Function(PetLifecycle) _then) = _$PetLifecycleCopyWithImpl;
@useResult
$Res call({
 PetLifecycleStatus status, DateTime? awaySince, int returnsCount
});




}
/// @nodoc
class _$PetLifecycleCopyWithImpl<$Res>
    implements $PetLifecycleCopyWith<$Res> {
  _$PetLifecycleCopyWithImpl(this._self, this._then);

  final PetLifecycle _self;
  final $Res Function(PetLifecycle) _then;

/// Create a copy of PetLifecycle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? awaySince = freezed,Object? returnsCount = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PetLifecycleStatus,awaySince: freezed == awaySince ? _self.awaySince : awaySince // ignore: cast_nullable_to_non_nullable
as DateTime?,returnsCount: null == returnsCount ? _self.returnsCount : returnsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetLifecycle].
extension PetLifecyclePatterns on PetLifecycle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetLifecycle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetLifecycle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetLifecycle value)  $default,){
final _that = this;
switch (_that) {
case _PetLifecycle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetLifecycle value)?  $default,){
final _that = this;
switch (_that) {
case _PetLifecycle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PetLifecycleStatus status,  DateTime? awaySince,  int returnsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetLifecycle() when $default != null:
return $default(_that.status,_that.awaySince,_that.returnsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PetLifecycleStatus status,  DateTime? awaySince,  int returnsCount)  $default,) {final _that = this;
switch (_that) {
case _PetLifecycle():
return $default(_that.status,_that.awaySince,_that.returnsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PetLifecycleStatus status,  DateTime? awaySince,  int returnsCount)?  $default,) {final _that = this;
switch (_that) {
case _PetLifecycle() when $default != null:
return $default(_that.status,_that.awaySince,_that.returnsCount);case _:
  return null;

}
}

}

/// @nodoc


class _PetLifecycle extends PetLifecycle {
  const _PetLifecycle({this.status = PetLifecycleStatus.active, this.awaySince, this.returnsCount = 0}): super._();
  

@override@JsonKey() final  PetLifecycleStatus status;
/// When pet "away" (if away).
@override final  DateTime? awaySince;
/// How many times returned (for balance/analytics later).
@override@JsonKey() final  int returnsCount;

/// Create a copy of PetLifecycle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetLifecycleCopyWith<_PetLifecycle> get copyWith => __$PetLifecycleCopyWithImpl<_PetLifecycle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetLifecycle&&(identical(other.status, status) || other.status == status)&&(identical(other.awaySince, awaySince) || other.awaySince == awaySince)&&(identical(other.returnsCount, returnsCount) || other.returnsCount == returnsCount));
}


@override
int get hashCode => Object.hash(runtimeType,status,awaySince,returnsCount);

@override
String toString() {
  return 'PetLifecycle(status: $status, awaySince: $awaySince, returnsCount: $returnsCount)';
}


}

/// @nodoc
abstract mixin class _$PetLifecycleCopyWith<$Res> implements $PetLifecycleCopyWith<$Res> {
  factory _$PetLifecycleCopyWith(_PetLifecycle value, $Res Function(_PetLifecycle) _then) = __$PetLifecycleCopyWithImpl;
@override @useResult
$Res call({
 PetLifecycleStatus status, DateTime? awaySince, int returnsCount
});




}
/// @nodoc
class __$PetLifecycleCopyWithImpl<$Res>
    implements _$PetLifecycleCopyWith<$Res> {
  __$PetLifecycleCopyWithImpl(this._self, this._then);

  final _PetLifecycle _self;
  final $Res Function(_PetLifecycle) _then;

/// Create a copy of PetLifecycle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? awaySince = freezed,Object? returnsCount = null,}) {
  return _then(_PetLifecycle(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PetLifecycleStatus,awaySince: freezed == awaySince ? _self.awaySince : awaySince // ignore: cast_nullable_to_non_nullable
as DateTime?,returnsCount: null == returnsCount ? _self.returnsCount : returnsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
