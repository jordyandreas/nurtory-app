// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pump_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PumpEntry {

 String get id; LogTime get loggedAt;/// 0 is allowed: a session can give nothing, and it still counts.
 int get amountMl;
/// Create a copy of PumpEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PumpEntryCopyWith<PumpEntry> get copyWith => _$PumpEntryCopyWithImpl<PumpEntry>(this as PumpEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PumpEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PumpEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.loggedAt, _this.loggedAt) || other.loggedAt == _this.loggedAt)&&(identical(other.amountMl, _this.amountMl) || other.amountMl == _this.amountMl));
}


@override
int get hashCode {
  final _this = this as PumpEntry;
  return Object.hash(runtimeType,_this.id,_this.loggedAt,_this.amountMl);
}

@override
String toString() {
  final _this = this as PumpEntry;
  return 'PumpEntry(id: ${_this.id}, loggedAt: ${_this.loggedAt}, amountMl: ${_this.amountMl})';
}


}

/// @nodoc
abstract mixin class $PumpEntryCopyWith<$Res>  {
  factory $PumpEntryCopyWith(PumpEntry value, $Res Function(PumpEntry) _then) = _$PumpEntryCopyWithImpl;
@useResult
$Res call({
 String id, LogTime loggedAt, int amountMl
});




}
/// @nodoc
class _$PumpEntryCopyWithImpl<$Res>
    implements $PumpEntryCopyWith<$Res> {
  _$PumpEntryCopyWithImpl(this._self, this._then);

  final PumpEntry _self;
  final $Res Function(PumpEntry) _then;

/// Create a copy of PumpEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? loggedAt = null,Object? amountMl = null,}) {
  return _then(PumpEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,amountMl: null == amountMl ? _self.amountMl : amountMl // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PumpEntry].
extension PumpEntryPatterns on PumpEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PumpEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PumpEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PumpEntry value)  $default,){
final _that = this;
switch (_that) {
case _PumpEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PumpEntry value)?  $default,){
final _that = this;
switch (_that) {
case _PumpEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LogTime loggedAt,  int amountMl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PumpEntry() when $default != null:
return $default(_that.id,_that.loggedAt,_that.amountMl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LogTime loggedAt,  int amountMl)  $default,) {final _that = this;
switch (_that) {
case _PumpEntry():
return $default(_that.id,_that.loggedAt,_that.amountMl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LogTime loggedAt,  int amountMl)?  $default,) {final _that = this;
switch (_that) {
case _PumpEntry() when $default != null:
return $default(_that.id,_that.loggedAt,_that.amountMl);case _:
  return null;

}
}

}

/// @nodoc


class _PumpEntry implements PumpEntry {
  const _PumpEntry({required this.id, required this.loggedAt, required this.amountMl});
  

@override final  String id;
@override final  LogTime loggedAt;
/// 0 is allowed: a session can give nothing, and it still counts.
@override final  int amountMl;

/// Create a copy of PumpEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PumpEntryCopyWith<_PumpEntry> get copyWith => __$PumpEntryCopyWithImpl<_PumpEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PumpEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.amountMl, amountMl) || other.amountMl == amountMl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,loggedAt,amountMl);
}

@override
String toString() {
    return 'PumpEntry(id: $id, loggedAt: $loggedAt, amountMl: $amountMl)';
}


}

/// @nodoc
abstract mixin class _$PumpEntryCopyWith<$Res> implements $PumpEntryCopyWith<$Res> {
  factory _$PumpEntryCopyWith(_PumpEntry value, $Res Function(_PumpEntry) _then) = __$PumpEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, LogTime loggedAt, int amountMl
});




}
/// @nodoc
class __$PumpEntryCopyWithImpl<$Res>
    implements _$PumpEntryCopyWith<$Res> {
  __$PumpEntryCopyWithImpl(this._self, this._then);

  final _PumpEntry _self;
  final $Res Function(_PumpEntry) _then;

/// Create a copy of PumpEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? loggedAt = null,Object? amountMl = null,}) {
  return _then(_PumpEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,amountMl: null == amountMl ? _self.amountMl : amountMl // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
