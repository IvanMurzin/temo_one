// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_cosmetics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CosmeticItemId {

 String get value;
/// Create a copy of CosmeticItemId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<CosmeticItemId> get copyWith => _$CosmeticItemIdCopyWithImpl<CosmeticItemId>(this as CosmeticItemId, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CosmeticItemId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'CosmeticItemId(value: $value)';
}


}

/// @nodoc
abstract mixin class $CosmeticItemIdCopyWith<$Res>  {
  factory $CosmeticItemIdCopyWith(CosmeticItemId value, $Res Function(CosmeticItemId) _then) = _$CosmeticItemIdCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$CosmeticItemIdCopyWithImpl<$Res>
    implements $CosmeticItemIdCopyWith<$Res> {
  _$CosmeticItemIdCopyWithImpl(this._self, this._then);

  final CosmeticItemId _self;
  final $Res Function(CosmeticItemId) _then;

/// Create a copy of CosmeticItemId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(_self.copyWith(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CosmeticItemId].
extension CosmeticItemIdPatterns on CosmeticItemId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CosmeticItemId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CosmeticItemId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CosmeticItemId value)  $default,){
final _that = this;
switch (_that) {
case _CosmeticItemId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CosmeticItemId value)?  $default,){
final _that = this;
switch (_that) {
case _CosmeticItemId() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CosmeticItemId() when $default != null:
return $default(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value)  $default,) {final _that = this;
switch (_that) {
case _CosmeticItemId():
return $default(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value)?  $default,) {final _that = this;
switch (_that) {
case _CosmeticItemId() when $default != null:
return $default(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _CosmeticItemId extends CosmeticItemId {
  const _CosmeticItemId(this.value): super._();
  

@override final  String value;

/// Create a copy of CosmeticItemId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CosmeticItemIdCopyWith<_CosmeticItemId> get copyWith => __$CosmeticItemIdCopyWithImpl<_CosmeticItemId>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CosmeticItemId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'CosmeticItemId(value: $value)';
}


}

/// @nodoc
abstract mixin class _$CosmeticItemIdCopyWith<$Res> implements $CosmeticItemIdCopyWith<$Res> {
  factory _$CosmeticItemIdCopyWith(_CosmeticItemId value, $Res Function(_CosmeticItemId) _then) = __$CosmeticItemIdCopyWithImpl;
@override @useResult
$Res call({
 String value
});




}
/// @nodoc
class __$CosmeticItemIdCopyWithImpl<$Res>
    implements _$CosmeticItemIdCopyWith<$Res> {
  __$CosmeticItemIdCopyWithImpl(this._self, this._then);

  final _CosmeticItemId _self;
  final $Res Function(_CosmeticItemId) _then;

/// Create a copy of CosmeticItemId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_CosmeticItemId(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$EquippedCosmetics {

 CosmeticItemId? get head; CosmeticItemId? get face; CosmeticItemId? get back; CosmeticItemId? get paws; CosmeticItemId? get hand; CosmeticItemId? get neck;
/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquippedCosmeticsCopyWith<EquippedCosmetics> get copyWith => _$EquippedCosmeticsCopyWithImpl<EquippedCosmetics>(this as EquippedCosmetics, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquippedCosmetics&&(identical(other.head, head) || other.head == head)&&(identical(other.face, face) || other.face == face)&&(identical(other.back, back) || other.back == back)&&(identical(other.paws, paws) || other.paws == paws)&&(identical(other.hand, hand) || other.hand == hand)&&(identical(other.neck, neck) || other.neck == neck));
}


@override
int get hashCode => Object.hash(runtimeType,head,face,back,paws,hand,neck);

@override
String toString() {
  return 'EquippedCosmetics(head: $head, face: $face, back: $back, paws: $paws, hand: $hand, neck: $neck)';
}


}

/// @nodoc
abstract mixin class $EquippedCosmeticsCopyWith<$Res>  {
  factory $EquippedCosmeticsCopyWith(EquippedCosmetics value, $Res Function(EquippedCosmetics) _then) = _$EquippedCosmeticsCopyWithImpl;
@useResult
$Res call({
 CosmeticItemId? head, CosmeticItemId? face, CosmeticItemId? back, CosmeticItemId? paws, CosmeticItemId? hand, CosmeticItemId? neck
});


$CosmeticItemIdCopyWith<$Res>? get head;$CosmeticItemIdCopyWith<$Res>? get face;$CosmeticItemIdCopyWith<$Res>? get back;$CosmeticItemIdCopyWith<$Res>? get paws;$CosmeticItemIdCopyWith<$Res>? get hand;$CosmeticItemIdCopyWith<$Res>? get neck;

}
/// @nodoc
class _$EquippedCosmeticsCopyWithImpl<$Res>
    implements $EquippedCosmeticsCopyWith<$Res> {
  _$EquippedCosmeticsCopyWithImpl(this._self, this._then);

  final EquippedCosmetics _self;
  final $Res Function(EquippedCosmetics) _then;

/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? head = freezed,Object? face = freezed,Object? back = freezed,Object? paws = freezed,Object? hand = freezed,Object? neck = freezed,}) {
  return _then(_self.copyWith(
head: freezed == head ? _self.head : head // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,face: freezed == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,back: freezed == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,paws: freezed == paws ? _self.paws : paws // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,hand: freezed == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,neck: freezed == neck ? _self.neck : neck // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,
  ));
}
/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get head {
    if (_self.head == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.head!, (value) {
    return _then(_self.copyWith(head: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get face {
    if (_self.face == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.face!, (value) {
    return _then(_self.copyWith(face: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get back {
    if (_self.back == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.back!, (value) {
    return _then(_self.copyWith(back: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get paws {
    if (_self.paws == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.paws!, (value) {
    return _then(_self.copyWith(paws: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get hand {
    if (_self.hand == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.hand!, (value) {
    return _then(_self.copyWith(hand: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get neck {
    if (_self.neck == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.neck!, (value) {
    return _then(_self.copyWith(neck: value));
  });
}
}


/// Adds pattern-matching-related methods to [EquippedCosmetics].
extension EquippedCosmeticsPatterns on EquippedCosmetics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquippedCosmetics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquippedCosmetics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquippedCosmetics value)  $default,){
final _that = this;
switch (_that) {
case _EquippedCosmetics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquippedCosmetics value)?  $default,){
final _that = this;
switch (_that) {
case _EquippedCosmetics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CosmeticItemId? head,  CosmeticItemId? face,  CosmeticItemId? back,  CosmeticItemId? paws,  CosmeticItemId? hand,  CosmeticItemId? neck)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquippedCosmetics() when $default != null:
return $default(_that.head,_that.face,_that.back,_that.paws,_that.hand,_that.neck);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CosmeticItemId? head,  CosmeticItemId? face,  CosmeticItemId? back,  CosmeticItemId? paws,  CosmeticItemId? hand,  CosmeticItemId? neck)  $default,) {final _that = this;
switch (_that) {
case _EquippedCosmetics():
return $default(_that.head,_that.face,_that.back,_that.paws,_that.hand,_that.neck);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CosmeticItemId? head,  CosmeticItemId? face,  CosmeticItemId? back,  CosmeticItemId? paws,  CosmeticItemId? hand,  CosmeticItemId? neck)?  $default,) {final _that = this;
switch (_that) {
case _EquippedCosmetics() when $default != null:
return $default(_that.head,_that.face,_that.back,_that.paws,_that.hand,_that.neck);case _:
  return null;

}
}

}

/// @nodoc


class _EquippedCosmetics extends EquippedCosmetics {
  const _EquippedCosmetics({this.head, this.face, this.back, this.paws, this.hand, this.neck}): super._();
  

@override final  CosmeticItemId? head;
@override final  CosmeticItemId? face;
@override final  CosmeticItemId? back;
@override final  CosmeticItemId? paws;
@override final  CosmeticItemId? hand;
@override final  CosmeticItemId? neck;

/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquippedCosmeticsCopyWith<_EquippedCosmetics> get copyWith => __$EquippedCosmeticsCopyWithImpl<_EquippedCosmetics>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquippedCosmetics&&(identical(other.head, head) || other.head == head)&&(identical(other.face, face) || other.face == face)&&(identical(other.back, back) || other.back == back)&&(identical(other.paws, paws) || other.paws == paws)&&(identical(other.hand, hand) || other.hand == hand)&&(identical(other.neck, neck) || other.neck == neck));
}


@override
int get hashCode => Object.hash(runtimeType,head,face,back,paws,hand,neck);

@override
String toString() {
  return 'EquippedCosmetics(head: $head, face: $face, back: $back, paws: $paws, hand: $hand, neck: $neck)';
}


}

/// @nodoc
abstract mixin class _$EquippedCosmeticsCopyWith<$Res> implements $EquippedCosmeticsCopyWith<$Res> {
  factory _$EquippedCosmeticsCopyWith(_EquippedCosmetics value, $Res Function(_EquippedCosmetics) _then) = __$EquippedCosmeticsCopyWithImpl;
@override @useResult
$Res call({
 CosmeticItemId? head, CosmeticItemId? face, CosmeticItemId? back, CosmeticItemId? paws, CosmeticItemId? hand, CosmeticItemId? neck
});


@override $CosmeticItemIdCopyWith<$Res>? get head;@override $CosmeticItemIdCopyWith<$Res>? get face;@override $CosmeticItemIdCopyWith<$Res>? get back;@override $CosmeticItemIdCopyWith<$Res>? get paws;@override $CosmeticItemIdCopyWith<$Res>? get hand;@override $CosmeticItemIdCopyWith<$Res>? get neck;

}
/// @nodoc
class __$EquippedCosmeticsCopyWithImpl<$Res>
    implements _$EquippedCosmeticsCopyWith<$Res> {
  __$EquippedCosmeticsCopyWithImpl(this._self, this._then);

  final _EquippedCosmetics _self;
  final $Res Function(_EquippedCosmetics) _then;

/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? head = freezed,Object? face = freezed,Object? back = freezed,Object? paws = freezed,Object? hand = freezed,Object? neck = freezed,}) {
  return _then(_EquippedCosmetics(
head: freezed == head ? _self.head : head // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,face: freezed == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,back: freezed == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,paws: freezed == paws ? _self.paws : paws // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,hand: freezed == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,neck: freezed == neck ? _self.neck : neck // ignore: cast_nullable_to_non_nullable
as CosmeticItemId?,
  ));
}

/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get head {
    if (_self.head == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.head!, (value) {
    return _then(_self.copyWith(head: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get face {
    if (_self.face == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.face!, (value) {
    return _then(_self.copyWith(face: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get back {
    if (_self.back == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.back!, (value) {
    return _then(_self.copyWith(back: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get paws {
    if (_self.paws == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.paws!, (value) {
    return _then(_self.copyWith(paws: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get hand {
    if (_self.hand == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.hand!, (value) {
    return _then(_self.copyWith(hand: value));
  });
}/// Create a copy of EquippedCosmetics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CosmeticItemIdCopyWith<$Res>? get neck {
    if (_self.neck == null) {
    return null;
  }

  return $CosmeticItemIdCopyWith<$Res>(_self.neck!, (value) {
    return _then(_self.copyWith(neck: value));
  });
}
}

// dart format on
