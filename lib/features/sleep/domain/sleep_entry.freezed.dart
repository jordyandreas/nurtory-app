// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sleep_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SleepEntry {

 String get id; LogTime get loggedAt; SleepKind get kind;
/// Create a copy of SleepEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SleepEntryCopyWith<SleepEntry> get copyWith => _$SleepEntryCopyWithImpl<SleepEntry>(this as SleepEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SleepEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SleepEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.loggedAt, _this.loggedAt) || other.loggedAt == _this.loggedAt)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as SleepEntry;
  return Object.hash(runtimeType,_this.id,_this.loggedAt,_this.kind);
}

@override
String toString() {
  final _this = this as SleepEntry;
  return 'SleepEntry(id: ${_this.id}, loggedAt: ${_this.loggedAt}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $SleepEntryCopyWith<$Res>  {
  factory $SleepEntryCopyWith(SleepEntry value, $Res Function(SleepEntry) _then) = _$SleepEntryCopyWithImpl;
@useResult
$Res call({
 String id, LogTime loggedAt, SleepKind kind
});




}
/// @nodoc
class _$SleepEntryCopyWithImpl<$Res>
    implements $SleepEntryCopyWith<$Res> {
  _$SleepEntryCopyWithImpl(this._self, this._then);

  final SleepEntry _self;
  final $Res Function(SleepEntry) _then;

/// Create a copy of SleepEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? loggedAt = null,Object? kind = null,}) {
  return _then(SleepEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SleepKind,
  ));
}

}


/// Adds pattern-matching-related methods to [SleepEntry].
extension SleepEntryPatterns on SleepEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SleepEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SleepEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SleepEntry value)  $default,){
final _that = this;
switch (_that) {
case _SleepEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SleepEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SleepEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LogTime loggedAt,  SleepKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SleepEntry() when $default != null:
return $default(_that.id,_that.loggedAt,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LogTime loggedAt,  SleepKind kind)  $default,) {final _that = this;
switch (_that) {
case _SleepEntry():
return $default(_that.id,_that.loggedAt,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LogTime loggedAt,  SleepKind kind)?  $default,) {final _that = this;
switch (_that) {
case _SleepEntry() when $default != null:
return $default(_that.id,_that.loggedAt,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _SleepEntry implements SleepEntry {
  const _SleepEntry({required this.id, required this.loggedAt, required this.kind});
  

@override final  String id;
@override final  LogTime loggedAt;
@override final  SleepKind kind;

/// Create a copy of SleepEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SleepEntryCopyWith<_SleepEntry> get copyWith => __$SleepEntryCopyWithImpl<_SleepEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SleepEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,loggedAt,kind);
}

@override
String toString() {
    return 'SleepEntry(id: $id, loggedAt: $loggedAt, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$SleepEntryCopyWith<$Res> implements $SleepEntryCopyWith<$Res> {
  factory _$SleepEntryCopyWith(_SleepEntry value, $Res Function(_SleepEntry) _then) = __$SleepEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, LogTime loggedAt, SleepKind kind
});




}
/// @nodoc
class __$SleepEntryCopyWithImpl<$Res>
    implements _$SleepEntryCopyWith<$Res> {
  __$SleepEntryCopyWithImpl(this._self, this._then);

  final _SleepEntry _self;
  final $Res Function(_SleepEntry) _then;

/// Create a copy of SleepEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? loggedAt = null,Object? kind = null,}) {
  return _then(_SleepEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SleepKind,
  ));
}


}

// dart format on
