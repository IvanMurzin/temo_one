// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_id.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PetId {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetId);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PetId()';
}


}

/// @nodoc
class $PetIdCopyWith<$Res>  {
$PetIdCopyWith(PetId _, $Res Function(PetId) __);
}


/// Adds pattern-matching-related methods to [PetId].
extension PetIdPatterns on PetId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _PrimaryPetId value)?  primary,TResult Function( _CustomPetId value)?  custom,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrimaryPetId() when primary != null:
return primary(_that);case _CustomPetId() when custom != null:
return custom(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _PrimaryPetId value)  primary,required TResult Function( _CustomPetId value)  custom,}){
final _that = this;
switch (_that) {
case _PrimaryPetId():
return primary(_that);case _CustomPetId():
return custom(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _PrimaryPetId value)?  primary,TResult? Function( _CustomPetId value)?  custom,}){
final _that = this;
switch (_that) {
case _PrimaryPetId() when primary != null:
return primary(_that);case _CustomPetId() when custom != null:
return custom(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  primary,TResult Function( String value)?  custom,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrimaryPetId() when primary != null:
return primary();case _CustomPetId() when custom != null:
return custom(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  primary,required TResult Function( String value)  custom,}) {final _that = this;
switch (_that) {
case _PrimaryPetId():
return primary();case _CustomPetId():
return custom(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  primary,TResult? Function( String value)?  custom,}) {final _that = this;
switch (_that) {
case _PrimaryPetId() when primary != null:
return primary();case _CustomPetId() when custom != null:
return custom(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _PrimaryPetId extends PetId {
  const _PrimaryPetId(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrimaryPetId);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PetId.primary()';
}


}




/// @nodoc


class _CustomPetId extends PetId {
  const _CustomPetId(this.value): super._();
  

 final  String value;

/// Create a copy of PetId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomPetIdCopyWith<_CustomPetId> get copyWith => __$CustomPetIdCopyWithImpl<_CustomPetId>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomPetId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'PetId.custom(value: $value)';
}


}

/// @nodoc
abstract mixin class _$CustomPetIdCopyWith<$Res> implements $PetIdCopyWith<$Res> {
  factory _$CustomPetIdCopyWith(_CustomPetId value, $Res Function(_CustomPetId) _then) = __$CustomPetIdCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$CustomPetIdCopyWithImpl<$Res>
    implements _$CustomPetIdCopyWith<$Res> {
  __$CustomPetIdCopyWithImpl(this._self, this._then);

  final _CustomPetId _self;
  final $Res Function(_CustomPetId) _then;

/// Create a copy of PetId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_CustomPetId(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
