// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreReport {

 String get operation;// "buy", "equip", or "unequip"
 String get itemId; String get slot;// "head", "face", "back", "paws", "hand"
 int get walletBefore; int get walletAfter; bool get success; String? get errorMessage;
/// Create a copy of StoreReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreReportCopyWith<StoreReport> get copyWith => _$StoreReportCopyWithImpl<StoreReport>(this as StoreReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreReport&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.walletBefore, walletBefore) || other.walletBefore == walletBefore)&&(identical(other.walletAfter, walletAfter) || other.walletAfter == walletAfter)&&(identical(other.success, success) || other.success == success)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,operation,itemId,slot,walletBefore,walletAfter,success,errorMessage);

@override
String toString() {
  return 'StoreReport(operation: $operation, itemId: $itemId, slot: $slot, walletBefore: $walletBefore, walletAfter: $walletAfter, success: $success, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $StoreReportCopyWith<$Res>  {
  factory $StoreReportCopyWith(StoreReport value, $Res Function(StoreReport) _then) = _$StoreReportCopyWithImpl;
@useResult
$Res call({
 String operation, String itemId, String slot, int walletBefore, int walletAfter, bool success, String? errorMessage
});




}
/// @nodoc
class _$StoreReportCopyWithImpl<$Res>
    implements $StoreReportCopyWith<$Res> {
  _$StoreReportCopyWithImpl(this._self, this._then);

  final StoreReport _self;
  final $Res Function(StoreReport) _then;

/// Create a copy of StoreReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operation = null,Object? itemId = null,Object? slot = null,Object? walletBefore = null,Object? walletAfter = null,Object? success = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String,walletBefore: null == walletBefore ? _self.walletBefore : walletBefore // ignore: cast_nullable_to_non_nullable
as int,walletAfter: null == walletAfter ? _self.walletAfter : walletAfter // ignore: cast_nullable_to_non_nullable
as int,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreReport].
extension StoreReportPatterns on StoreReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreReport value)  $default,){
final _that = this;
switch (_that) {
case _StoreReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreReport value)?  $default,){
final _that = this;
switch (_that) {
case _StoreReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operation,  String itemId,  String slot,  int walletBefore,  int walletAfter,  bool success,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreReport() when $default != null:
return $default(_that.operation,_that.itemId,_that.slot,_that.walletBefore,_that.walletAfter,_that.success,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operation,  String itemId,  String slot,  int walletBefore,  int walletAfter,  bool success,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _StoreReport():
return $default(_that.operation,_that.itemId,_that.slot,_that.walletBefore,_that.walletAfter,_that.success,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operation,  String itemId,  String slot,  int walletBefore,  int walletAfter,  bool success,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _StoreReport() when $default != null:
return $default(_that.operation,_that.itemId,_that.slot,_that.walletBefore,_that.walletAfter,_that.success,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _StoreReport implements StoreReport {
  const _StoreReport({required this.operation, required this.itemId, required this.slot, required this.walletBefore, required this.walletAfter, required this.success, this.errorMessage});
  

@override final  String operation;
// "buy", "equip", or "unequip"
@override final  String itemId;
@override final  String slot;
// "head", "face", "back", "paws", "hand"
@override final  int walletBefore;
@override final  int walletAfter;
@override final  bool success;
@override final  String? errorMessage;

/// Create a copy of StoreReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreReportCopyWith<_StoreReport> get copyWith => __$StoreReportCopyWithImpl<_StoreReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreReport&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.walletBefore, walletBefore) || other.walletBefore == walletBefore)&&(identical(other.walletAfter, walletAfter) || other.walletAfter == walletAfter)&&(identical(other.success, success) || other.success == success)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,operation,itemId,slot,walletBefore,walletAfter,success,errorMessage);

@override
String toString() {
  return 'StoreReport(operation: $operation, itemId: $itemId, slot: $slot, walletBefore: $walletBefore, walletAfter: $walletAfter, success: $success, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$StoreReportCopyWith<$Res> implements $StoreReportCopyWith<$Res> {
  factory _$StoreReportCopyWith(_StoreReport value, $Res Function(_StoreReport) _then) = __$StoreReportCopyWithImpl;
@override @useResult
$Res call({
 String operation, String itemId, String slot, int walletBefore, int walletAfter, bool success, String? errorMessage
});




}
/// @nodoc
class __$StoreReportCopyWithImpl<$Res>
    implements _$StoreReportCopyWith<$Res> {
  __$StoreReportCopyWithImpl(this._self, this._then);

  final _StoreReport _self;
  final $Res Function(_StoreReport) _then;

/// Create a copy of StoreReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operation = null,Object? itemId = null,Object? slot = null,Object? walletBefore = null,Object? walletAfter = null,Object? success = null,Object? errorMessage = freezed,}) {
  return _then(_StoreReport(
operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String,walletBefore: null == walletBefore ? _self.walletBefore : walletBefore // ignore: cast_nullable_to_non_nullable
as int,walletAfter: null == walletAfter ? _self.walletAfter : walletAfter // ignore: cast_nullable_to_non_nullable
as int,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
