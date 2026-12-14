// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedSummary {

 int get count; int get totalMl; int get nursingMinutes;/// Per bottle. Null without any bottle, which is not the same as 0 ml.
 int? get averageMl;
/// Create a copy of FeedSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedSummaryCopyWith<FeedSummary> get copyWith => _$FeedSummaryCopyWithImpl<FeedSummary>(this as FeedSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FeedSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedSummary&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.totalMl, _this.totalMl) || other.totalMl == _this.totalMl)&&(identical(other.nursingMinutes, _this.nursingMinutes) || other.nursingMinutes == _this.nursingMinutes)&&(identical(other.averageMl, _this.averageMl) || other.averageMl == _this.averageMl));
}


@override
int get hashCode {
  final _this = this as FeedSummary;
  return Object.hash(runtimeType,_this.count,_this.totalMl,_this.nursingMinutes,_this.averageMl);
}

@override
String toString() {
  final _this = this as FeedSummary;
  return 'FeedSummary(count: ${_this.count}, totalMl: ${_this.totalMl}, nursingMinutes: ${_this.nursingMinutes}, averageMl: ${_this.averageMl})';
}


}

/// @nodoc
abstract mixin class $FeedSummaryCopyWith<$Res>  {
  factory $FeedSummaryCopyWith(FeedSummary value, $Res Function(FeedSummary) _then) = _$FeedSummaryCopyWithImpl;
@useResult
$Res call({
 int count, int totalMl, int nursingMinutes, int? averageMl
});




}
/// @nodoc
class _$FeedSummaryCopyWithImpl<$Res>
    implements $FeedSummaryCopyWith<$Res> {
  _$FeedSummaryCopyWithImpl(this._self, this._then);

  final FeedSummary _self;
  final $Res Function(FeedSummary) _then;

/// Create a copy of FeedSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? totalMl = null,Object? nursingMinutes = null,Object? averageMl = freezed,}) {
  return _then(FeedSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalMl: null == totalMl ? _self.totalMl : totalMl // ignore: cast_nullable_to_non_nullable
as int,nursingMinutes: null == nursingMinutes ? _self.nursingMinutes : nursingMinutes // ignore: cast_nullable_to_non_nullable
as int,averageMl: freezed == averageMl ? _self.averageMl : averageMl // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedSummary].
extension FeedSummaryPatterns on FeedSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedSummary value)  $default,){
final _that = this;
switch (_that) {
case _FeedSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedSummary value)?  $default,){
final _that = this;
switch (_that) {
case _FeedSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int totalMl,  int nursingMinutes,  int? averageMl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedSummary() when $default != null:
return $default(_that.count,_that.totalMl,_that.nursingMinutes,_that.averageMl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int totalMl,  int nursingMinutes,  int? averageMl)  $default,) {final _that = this;
switch (_that) {
case _FeedSummary():
return $default(_that.count,_that.totalMl,_that.nursingMinutes,_that.averageMl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int totalMl,  int nursingMinutes,  int? averageMl)?  $default,) {final _that = this;
switch (_that) {
case _FeedSummary() when $default != null:
return $default(_that.count,_that.totalMl,_that.nursingMinutes,_that.averageMl);case _:
  return null;

}
}

}

/// @nodoc


class _FeedSummary implements FeedSummary {
  const _FeedSummary({required this.count, required this.totalMl, required this.nursingMinutes, this.averageMl});
  

@override final  int count;
@override final  int totalMl;
@override final  int nursingMinutes;
/// Per bottle. Null without any bottle, which is not the same as 0 ml.
@override final  int? averageMl;

/// Create a copy of FeedSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedSummaryCopyWith<_FeedSummary> get copyWith => __$FeedSummaryCopyWithImpl<_FeedSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedSummary&&(identical(other.count, count) || other.count == count)&&(identical(other.totalMl, totalMl) || other.totalMl == totalMl)&&(identical(other.nursingMinutes, nursingMinutes) || other.nursingMinutes == nursingMinutes)&&(identical(other.averageMl, averageMl) || other.averageMl == averageMl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,totalMl,nursingMinutes,averageMl);
}

@override
String toString() {
    return 'FeedSummary(count: $count, totalMl: $totalMl, nursingMinutes: $nursingMinutes, averageMl: $averageMl)';
}


}

/// @nodoc
abstract mixin class _$FeedSummaryCopyWith<$Res> implements $FeedSummaryCopyWith<$Res> {
  factory _$FeedSummaryCopyWith(_FeedSummary value, $Res Function(_FeedSummary) _then) = __$FeedSummaryCopyWithImpl;
@override @useResult
$Res call({
 int count, int totalMl, int nursingMinutes, int? averageMl
});




}
/// @nodoc
class __$FeedSummaryCopyWithImpl<$Res>
    implements _$FeedSummaryCopyWith<$Res> {
  __$FeedSummaryCopyWithImpl(this._self, this._then);

  final _FeedSummary _self;
  final $Res Function(_FeedSummary) _then;

/// Create a copy of FeedSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? totalMl = null,Object? nursingMinutes = null,Object? averageMl = freezed,}) {
  return _then(_FeedSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalMl: null == totalMl ? _self.totalMl : totalMl // ignore: cast_nullable_to_non_nullable
as int,nursingMinutes: null == nursingMinutes ? _self.nursingMinutes : nursingMinutes // ignore: cast_nullable_to_non_nullable
as int,averageMl: freezed == averageMl ? _self.averageMl : averageMl // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
