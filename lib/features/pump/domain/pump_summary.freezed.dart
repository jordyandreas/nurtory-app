// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pump_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PumpSummary {

 int get count; int get totalMl;/// Per session. Null without any session, which is not the same as 0 ml.
 int? get averageMl;
/// Create a copy of PumpSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PumpSummaryCopyWith<PumpSummary> get copyWith => _$PumpSummaryCopyWithImpl<PumpSummary>(this as PumpSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PumpSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PumpSummary&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.totalMl, _this.totalMl) || other.totalMl == _this.totalMl)&&(identical(other.averageMl, _this.averageMl) || other.averageMl == _this.averageMl));
}


@override
int get hashCode {
  final _this = this as PumpSummary;
  return Object.hash(runtimeType,_this.count,_this.totalMl,_this.averageMl);
}

@override
String toString() {
  final _this = this as PumpSummary;
  return 'PumpSummary(count: ${_this.count}, totalMl: ${_this.totalMl}, averageMl: ${_this.averageMl})';
}


}

/// @nodoc
abstract mixin class $PumpSummaryCopyWith<$Res>  {
  factory $PumpSummaryCopyWith(PumpSummary value, $Res Function(PumpSummary) _then) = _$PumpSummaryCopyWithImpl;
@useResult
$Res call({
 int count, int totalMl, int? averageMl
});




}
/// @nodoc
class _$PumpSummaryCopyWithImpl<$Res>
    implements $PumpSummaryCopyWith<$Res> {
  _$PumpSummaryCopyWithImpl(this._self, this._then);

  final PumpSummary _self;
  final $Res Function(PumpSummary) _then;

/// Create a copy of PumpSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? totalMl = null,Object? averageMl = freezed,}) {
  return _then(PumpSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalMl: null == totalMl ? _self.totalMl : totalMl // ignore: cast_nullable_to_non_nullable
as int,averageMl: freezed == averageMl ? _self.averageMl : averageMl // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PumpSummary].
extension PumpSummaryPatterns on PumpSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PumpSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PumpSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PumpSummary value)  $default,){
final _that = this;
switch (_that) {
case _PumpSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PumpSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PumpSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int totalMl,  int? averageMl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PumpSummary() when $default != null:
return $default(_that.count,_that.totalMl,_that.averageMl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int totalMl,  int? averageMl)  $default,) {final _that = this;
switch (_that) {
case _PumpSummary():
return $default(_that.count,_that.totalMl,_that.averageMl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int totalMl,  int? averageMl)?  $default,) {final _that = this;
switch (_that) {
case _PumpSummary() when $default != null:
return $default(_that.count,_that.totalMl,_that.averageMl);case _:
  return null;

}
}

}

/// @nodoc


class _PumpSummary implements PumpSummary {
  const _PumpSummary({required this.count, required this.totalMl, this.averageMl});
  

@override final  int count;
@override final  int totalMl;
/// Per session. Null without any session, which is not the same as 0 ml.
@override final  int? averageMl;

/// Create a copy of PumpSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PumpSummaryCopyWith<_PumpSummary> get copyWith => __$PumpSummaryCopyWithImpl<_PumpSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PumpSummary&&(identical(other.count, count) || other.count == count)&&(identical(other.totalMl, totalMl) || other.totalMl == totalMl)&&(identical(other.averageMl, averageMl) || other.averageMl == averageMl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,totalMl,averageMl);
}

@override
String toString() {
    return 'PumpSummary(count: $count, totalMl: $totalMl, averageMl: $averageMl)';
}


}

/// @nodoc
abstract mixin class _$PumpSummaryCopyWith<$Res> implements $PumpSummaryCopyWith<$Res> {
  factory _$PumpSummaryCopyWith(_PumpSummary value, $Res Function(_PumpSummary) _then) = __$PumpSummaryCopyWithImpl;
@override @useResult
$Res call({
 int count, int totalMl, int? averageMl
});




}
/// @nodoc
class __$PumpSummaryCopyWithImpl<$Res>
    implements _$PumpSummaryCopyWith<$Res> {
  __$PumpSummaryCopyWithImpl(this._self, this._then);

  final _PumpSummary _self;
  final $Res Function(_PumpSummary) _then;

/// Create a copy of PumpSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? totalMl = null,Object? averageMl = freezed,}) {
  return _then(_PumpSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalMl: null == totalMl ? _self.totalMl : totalMl // ignore: cast_nullable_to_non_nullable
as int,averageMl: freezed == averageMl ? _self.averageMl : averageMl // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
