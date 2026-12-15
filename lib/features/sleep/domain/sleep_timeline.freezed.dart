// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sleep_timeline.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SleepSummary {

 int get count; int get totalMinutes; int get longestMinutes;/// 0 without any sleep, as on the web.
 int get averageMinutes;
/// Create a copy of SleepSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SleepSummaryCopyWith<SleepSummary> get copyWith => _$SleepSummaryCopyWithImpl<SleepSummary>(this as SleepSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SleepSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SleepSummary&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.totalMinutes, _this.totalMinutes) || other.totalMinutes == _this.totalMinutes)&&(identical(other.longestMinutes, _this.longestMinutes) || other.longestMinutes == _this.longestMinutes)&&(identical(other.averageMinutes, _this.averageMinutes) || other.averageMinutes == _this.averageMinutes));
}


@override
int get hashCode {
  final _this = this as SleepSummary;
  return Object.hash(runtimeType,_this.count,_this.totalMinutes,_this.longestMinutes,_this.averageMinutes);
}

@override
String toString() {
  final _this = this as SleepSummary;
  return 'SleepSummary(count: ${_this.count}, totalMinutes: ${_this.totalMinutes}, longestMinutes: ${_this.longestMinutes}, averageMinutes: ${_this.averageMinutes})';
}


}

/// @nodoc
abstract mixin class $SleepSummaryCopyWith<$Res>  {
  factory $SleepSummaryCopyWith(SleepSummary value, $Res Function(SleepSummary) _then) = _$SleepSummaryCopyWithImpl;
@useResult
$Res call({
 int count, int totalMinutes, int longestMinutes, int averageMinutes
});




}
/// @nodoc
class _$SleepSummaryCopyWithImpl<$Res>
    implements $SleepSummaryCopyWith<$Res> {
  _$SleepSummaryCopyWithImpl(this._self, this._then);

  final SleepSummary _self;
  final $Res Function(SleepSummary) _then;

/// Create a copy of SleepSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? totalMinutes = null,Object? longestMinutes = null,Object? averageMinutes = null,}) {
  return _then(SleepSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,longestMinutes: null == longestMinutes ? _self.longestMinutes : longestMinutes // ignore: cast_nullable_to_non_nullable
as int,averageMinutes: null == averageMinutes ? _self.averageMinutes : averageMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SleepSummary].
extension SleepSummaryPatterns on SleepSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SleepSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SleepSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SleepSummary value)  $default,){
final _that = this;
switch (_that) {
case _SleepSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SleepSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SleepSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int totalMinutes,  int longestMinutes,  int averageMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SleepSummary() when $default != null:
return $default(_that.count,_that.totalMinutes,_that.longestMinutes,_that.averageMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int totalMinutes,  int longestMinutes,  int averageMinutes)  $default,) {final _that = this;
switch (_that) {
case _SleepSummary():
return $default(_that.count,_that.totalMinutes,_that.longestMinutes,_that.averageMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int totalMinutes,  int longestMinutes,  int averageMinutes)?  $default,) {final _that = this;
switch (_that) {
case _SleepSummary() when $default != null:
return $default(_that.count,_that.totalMinutes,_that.longestMinutes,_that.averageMinutes);case _:
  return null;

}
}

}

/// @nodoc


class _SleepSummary implements SleepSummary {
  const _SleepSummary({required this.count, required this.totalMinutes, required this.longestMinutes, required this.averageMinutes});
  

@override final  int count;
@override final  int totalMinutes;
@override final  int longestMinutes;
/// 0 without any sleep, as on the web.
@override final  int averageMinutes;

/// Create a copy of SleepSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SleepSummaryCopyWith<_SleepSummary> get copyWith => __$SleepSummaryCopyWithImpl<_SleepSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SleepSummary&&(identical(other.count, count) || other.count == count)&&(identical(other.totalMinutes, totalMinutes) || other.totalMinutes == totalMinutes)&&(identical(other.longestMinutes, longestMinutes) || other.longestMinutes == longestMinutes)&&(identical(other.averageMinutes, averageMinutes) || other.averageMinutes == averageMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,totalMinutes,longestMinutes,averageMinutes);
}

@override
String toString() {
    return 'SleepSummary(count: $count, totalMinutes: $totalMinutes, longestMinutes: $longestMinutes, averageMinutes: $averageMinutes)';
}


}

/// @nodoc
abstract mixin class _$SleepSummaryCopyWith<$Res> implements $SleepSummaryCopyWith<$Res> {
  factory _$SleepSummaryCopyWith(_SleepSummary value, $Res Function(_SleepSummary) _then) = __$SleepSummaryCopyWithImpl;
@override @useResult
$Res call({
 int count, int totalMinutes, int longestMinutes, int averageMinutes
});




}
/// @nodoc
class __$SleepSummaryCopyWithImpl<$Res>
    implements _$SleepSummaryCopyWith<$Res> {
  __$SleepSummaryCopyWithImpl(this._self, this._then);

  final _SleepSummary _self;
  final $Res Function(_SleepSummary) _then;

/// Create a copy of SleepSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? totalMinutes = null,Object? longestMinutes = null,Object? averageMinutes = null,}) {
  return _then(_SleepSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,longestMinutes: null == longestMinutes ? _self.longestMinutes : longestMinutes // ignore: cast_nullable_to_non_nullable
as int,averageMinutes: null == averageMinutes ? _self.averageMinutes : averageMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
