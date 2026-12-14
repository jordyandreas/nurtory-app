// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedEntry {

 String get id; LogTime get loggedAt;
/// Create a copy of FeedEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedEntryCopyWith<FeedEntry> get copyWith => _$FeedEntryCopyWithImpl<FeedEntry>(this as FeedEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FeedEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.loggedAt, _this.loggedAt) || other.loggedAt == _this.loggedAt));
}


@override
int get hashCode {
  final _this = this as FeedEntry;
  return Object.hash(runtimeType,_this.id,_this.loggedAt);
}

@override
String toString() {
  final _this = this as FeedEntry;
  return 'FeedEntry(id: ${_this.id}, loggedAt: ${_this.loggedAt})';
}


}

/// @nodoc
abstract mixin class $FeedEntryCopyWith<$Res>  {
  factory $FeedEntryCopyWith(FeedEntry value, $Res Function(FeedEntry) _then) = _$FeedEntryCopyWithImpl;
@useResult
$Res call({
 String id, LogTime loggedAt
});




}
/// @nodoc
class _$FeedEntryCopyWithImpl<$Res>
    implements $FeedEntryCopyWith<$Res> {
  _$FeedEntryCopyWithImpl(this._self, this._then);

  final FeedEntry _self;
  final $Res Function(FeedEntry) _then;

/// Create a copy of FeedEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? loggedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedEntry].
extension FeedEntryPatterns on FeedEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Nursing value)?  nursing,TResult Function( BottleFeed value)?  bottle,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Nursing() when nursing != null:
return nursing(_that);case BottleFeed() when bottle != null:
return bottle(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Nursing value)  nursing,required TResult Function( BottleFeed value)  bottle,}){
final _that = this;
switch (_that) {
case Nursing():
return nursing(_that);case BottleFeed():
return bottle(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Nursing value)?  nursing,TResult? Function( BottleFeed value)?  bottle,}){
final _that = this;
switch (_that) {
case Nursing() when nursing != null:
return nursing(_that);case BottleFeed() when bottle != null:
return bottle(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  LogTime loggedAt,  FeedSide? side,  int? minutes)?  nursing,TResult Function( String id,  LogTime loggedAt,  BottleMilk milk,  int? amountMl)?  bottle,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Nursing() when nursing != null:
return nursing(_that.id,_that.loggedAt,_that.side,_that.minutes);case BottleFeed() when bottle != null:
return bottle(_that.id,_that.loggedAt,_that.milk,_that.amountMl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  LogTime loggedAt,  FeedSide? side,  int? minutes)  nursing,required TResult Function( String id,  LogTime loggedAt,  BottleMilk milk,  int? amountMl)  bottle,}) {final _that = this;
switch (_that) {
case Nursing():
return nursing(_that.id,_that.loggedAt,_that.side,_that.minutes);case BottleFeed():
return bottle(_that.id,_that.loggedAt,_that.milk,_that.amountMl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  LogTime loggedAt,  FeedSide? side,  int? minutes)?  nursing,TResult? Function( String id,  LogTime loggedAt,  BottleMilk milk,  int? amountMl)?  bottle,}) {final _that = this;
switch (_that) {
case Nursing() when nursing != null:
return nursing(_that.id,_that.loggedAt,_that.side,_that.minutes);case BottleFeed() when bottle != null:
return bottle(_that.id,_that.loggedAt,_that.milk,_that.amountMl);case _:
  return null;

}
}

}

/// @nodoc


class Nursing implements FeedEntry {
  const Nursing({required this.id, required this.loggedAt, this.side, this.minutes});
  

@override final  String id;
@override final  LogTime loggedAt;
 final  FeedSide? side;
 final  int? minutes;

/// Create a copy of FeedEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NursingCopyWith<Nursing> get copyWith => _$NursingCopyWithImpl<Nursing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Nursing&&(identical(other.id, id) || other.id == id)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.side, side) || other.side == side)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,loggedAt,side,minutes);
}

@override
String toString() {
    return 'FeedEntry.nursing(id: $id, loggedAt: $loggedAt, side: $side, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $NursingCopyWith<$Res> implements $FeedEntryCopyWith<$Res> {
  factory $NursingCopyWith(Nursing value, $Res Function(Nursing) _then) = _$NursingCopyWithImpl;
@override @useResult
$Res call({
 String id, LogTime loggedAt, FeedSide? side, int? minutes
});




}
/// @nodoc
class _$NursingCopyWithImpl<$Res>
    implements $NursingCopyWith<$Res> {
  _$NursingCopyWithImpl(this._self, this._then);

  final Nursing _self;
  final $Res Function(Nursing) _then;

/// Create a copy of FeedEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? loggedAt = null,Object? side = freezed,Object? minutes = freezed,}) {
  return _then(Nursing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,side: freezed == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as FeedSide?,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class BottleFeed implements FeedEntry {
  const BottleFeed({required this.id, required this.loggedAt, required this.milk, this.amountMl});
  

@override final  String id;
@override final  LogTime loggedAt;
 final  BottleMilk milk;
 final  int? amountMl;

/// Create a copy of FeedEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BottleFeedCopyWith<BottleFeed> get copyWith => _$BottleFeedCopyWithImpl<BottleFeed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BottleFeed&&(identical(other.id, id) || other.id == id)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.milk, milk) || other.milk == milk)&&(identical(other.amountMl, amountMl) || other.amountMl == amountMl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,loggedAt,milk,amountMl);
}

@override
String toString() {
    return 'FeedEntry.bottle(id: $id, loggedAt: $loggedAt, milk: $milk, amountMl: $amountMl)';
}


}

/// @nodoc
abstract mixin class $BottleFeedCopyWith<$Res> implements $FeedEntryCopyWith<$Res> {
  factory $BottleFeedCopyWith(BottleFeed value, $Res Function(BottleFeed) _then) = _$BottleFeedCopyWithImpl;
@override @useResult
$Res call({
 String id, LogTime loggedAt, BottleMilk milk, int? amountMl
});




}
/// @nodoc
class _$BottleFeedCopyWithImpl<$Res>
    implements $BottleFeedCopyWith<$Res> {
  _$BottleFeedCopyWithImpl(this._self, this._then);

  final BottleFeed _self;
  final $Res Function(BottleFeed) _then;

/// Create a copy of FeedEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? loggedAt = null,Object? milk = null,Object? amountMl = freezed,}) {
  return _then(BottleFeed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as LogTime,milk: null == milk ? _self.milk : milk // ignore: cast_nullable_to_non_nullable
as BottleMilk,amountMl: freezed == amountMl ? _self.amountMl : amountMl // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
