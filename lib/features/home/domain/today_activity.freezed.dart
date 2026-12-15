// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TodayActivity {

 int get logCount; int get feedCount; int get feedMl; int get pumpCount; int get pumpMl;/// Finished sleep on the day, a night across midnight included. A sleep
/// that is still running is not in it.
 int get sleepMinutes;
/// Create a copy of TodayActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayActivityCopyWith<TodayActivity> get copyWith => _$TodayActivityCopyWithImpl<TodayActivity>(this as TodayActivity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TodayActivity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayActivity&&(identical(other.logCount, _this.logCount) || other.logCount == _this.logCount)&&(identical(other.feedCount, _this.feedCount) || other.feedCount == _this.feedCount)&&(identical(other.feedMl, _this.feedMl) || other.feedMl == _this.feedMl)&&(identical(other.pumpCount, _this.pumpCount) || other.pumpCount == _this.pumpCount)&&(identical(other.pumpMl, _this.pumpMl) || other.pumpMl == _this.pumpMl)&&(identical(other.sleepMinutes, _this.sleepMinutes) || other.sleepMinutes == _this.sleepMinutes));
}


@override
int get hashCode {
  final _this = this as TodayActivity;
  return Object.hash(runtimeType,_this.logCount,_this.feedCount,_this.feedMl,_this.pumpCount,_this.pumpMl,_this.sleepMinutes);
}

@override
String toString() {
  final _this = this as TodayActivity;
  return 'TodayActivity(logCount: ${_this.logCount}, feedCount: ${_this.feedCount}, feedMl: ${_this.feedMl}, pumpCount: ${_this.pumpCount}, pumpMl: ${_this.pumpMl}, sleepMinutes: ${_this.sleepMinutes})';
}


}

/// @nodoc
abstract mixin class $TodayActivityCopyWith<$Res>  {
  factory $TodayActivityCopyWith(TodayActivity value, $Res Function(TodayActivity) _then) = _$TodayActivityCopyWithImpl;
@useResult
$Res call({
 int logCount, int feedCount, int feedMl, int pumpCount, int pumpMl, int sleepMinutes
});




}
/// @nodoc
class _$TodayActivityCopyWithImpl<$Res>
    implements $TodayActivityCopyWith<$Res> {
  _$TodayActivityCopyWithImpl(this._self, this._then);

  final TodayActivity _self;
  final $Res Function(TodayActivity) _then;

/// Create a copy of TodayActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? logCount = null,Object? feedCount = null,Object? feedMl = null,Object? pumpCount = null,Object? pumpMl = null,Object? sleepMinutes = null,}) {
  return _then(TodayActivity(
logCount: null == logCount ? _self.logCount : logCount // ignore: cast_nullable_to_non_nullable
as int,feedCount: null == feedCount ? _self.feedCount : feedCount // ignore: cast_nullable_to_non_nullable
as int,feedMl: null == feedMl ? _self.feedMl : feedMl // ignore: cast_nullable_to_non_nullable
as int,pumpCount: null == pumpCount ? _self.pumpCount : pumpCount // ignore: cast_nullable_to_non_nullable
as int,pumpMl: null == pumpMl ? _self.pumpMl : pumpMl // ignore: cast_nullable_to_non_nullable
as int,sleepMinutes: null == sleepMinutes ? _self.sleepMinutes : sleepMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayActivity].
extension TodayActivityPatterns on TodayActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayActivity value)  $default,){
final _that = this;
switch (_that) {
case _TodayActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayActivity value)?  $default,){
final _that = this;
switch (_that) {
case _TodayActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int logCount,  int feedCount,  int feedMl,  int pumpCount,  int pumpMl,  int sleepMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayActivity() when $default != null:
return $default(_that.logCount,_that.feedCount,_that.feedMl,_that.pumpCount,_that.pumpMl,_that.sleepMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int logCount,  int feedCount,  int feedMl,  int pumpCount,  int pumpMl,  int sleepMinutes)  $default,) {final _that = this;
switch (_that) {
case _TodayActivity():
return $default(_that.logCount,_that.feedCount,_that.feedMl,_that.pumpCount,_that.pumpMl,_that.sleepMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int logCount,  int feedCount,  int feedMl,  int pumpCount,  int pumpMl,  int sleepMinutes)?  $default,) {final _that = this;
switch (_that) {
case _TodayActivity() when $default != null:
return $default(_that.logCount,_that.feedCount,_that.feedMl,_that.pumpCount,_that.pumpMl,_that.sleepMinutes);case _:
  return null;

}
}

}

/// @nodoc


class _TodayActivity implements TodayActivity {
  const _TodayActivity({required this.logCount, required this.feedCount, required this.feedMl, required this.pumpCount, required this.pumpMl, required this.sleepMinutes});
  

@override final  int logCount;
@override final  int feedCount;
@override final  int feedMl;
@override final  int pumpCount;
@override final  int pumpMl;
/// Finished sleep on the day, a night across midnight included. A sleep
/// that is still running is not in it.
@override final  int sleepMinutes;

/// Create a copy of TodayActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayActivityCopyWith<_TodayActivity> get copyWith => __$TodayActivityCopyWithImpl<_TodayActivity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayActivity&&(identical(other.logCount, logCount) || other.logCount == logCount)&&(identical(other.feedCount, feedCount) || other.feedCount == feedCount)&&(identical(other.feedMl, feedMl) || other.feedMl == feedMl)&&(identical(other.pumpCount, pumpCount) || other.pumpCount == pumpCount)&&(identical(other.pumpMl, pumpMl) || other.pumpMl == pumpMl)&&(identical(other.sleepMinutes, sleepMinutes) || other.sleepMinutes == sleepMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,logCount,feedCount,feedMl,pumpCount,pumpMl,sleepMinutes);
}

@override
String toString() {
    return 'TodayActivity(logCount: $logCount, feedCount: $feedCount, feedMl: $feedMl, pumpCount: $pumpCount, pumpMl: $pumpMl, sleepMinutes: $sleepMinutes)';
}


}

/// @nodoc
abstract mixin class _$TodayActivityCopyWith<$Res> implements $TodayActivityCopyWith<$Res> {
  factory _$TodayActivityCopyWith(_TodayActivity value, $Res Function(_TodayActivity) _then) = __$TodayActivityCopyWithImpl;
@override @useResult
$Res call({
 int logCount, int feedCount, int feedMl, int pumpCount, int pumpMl, int sleepMinutes
});




}
/// @nodoc
class __$TodayActivityCopyWithImpl<$Res>
    implements _$TodayActivityCopyWith<$Res> {
  __$TodayActivityCopyWithImpl(this._self, this._then);

  final _TodayActivity _self;
  final $Res Function(_TodayActivity) _then;

/// Create a copy of TodayActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? logCount = null,Object? feedCount = null,Object? feedMl = null,Object? pumpCount = null,Object? pumpMl = null,Object? sleepMinutes = null,}) {
  return _then(_TodayActivity(
logCount: null == logCount ? _self.logCount : logCount // ignore: cast_nullable_to_non_nullable
as int,feedCount: null == feedCount ? _self.feedCount : feedCount // ignore: cast_nullable_to_non_nullable
as int,feedMl: null == feedMl ? _self.feedMl : feedMl // ignore: cast_nullable_to_non_nullable
as int,pumpCount: null == pumpCount ? _self.pumpCount : pumpCount // ignore: cast_nullable_to_non_nullable
as int,pumpMl: null == pumpMl ? _self.pumpMl : pumpMl // ignore: cast_nullable_to_non_nullable
as int,sleepMinutes: null == sleepMinutes ? _self.sleepMinutes : sleepMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
