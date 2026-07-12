// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventDto {

 int get id; String get title;@JsonKey(name: 'date_time') DateTime get dateTime;@JsonKey(name: 'church_id') int get churchId;@JsonKey(name: 'created_by') int get createdBy;@JsonKey(name: 'has_points') bool get hasPoints; int get points;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'repeated_event_id') int? get repeatedEventId;
/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDtoCopyWith<EventDto> get copyWith => _$EventDtoCopyWithImpl<EventDto>(this as EventDto, _$identity);

  /// Serializes this EventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.dateTime, dateTime) || other.dateTime == dateTime)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.hasPoints, hasPoints) || other.hasPoints == hasPoints)&&(identical(other.points, points) || other.points == points)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.repeatedEventId, repeatedEventId) || other.repeatedEventId == repeatedEventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,dateTime,churchId,createdBy,hasPoints,points,imageUrl,createdAt,repeatedEventId);

@override
String toString() {
  return 'EventDto(id: $id, title: $title, dateTime: $dateTime, churchId: $churchId, createdBy: $createdBy, hasPoints: $hasPoints, points: $points, imageUrl: $imageUrl, createdAt: $createdAt, repeatedEventId: $repeatedEventId)';
}


}

/// @nodoc
abstract mixin class $EventDtoCopyWith<$Res>  {
  factory $EventDtoCopyWith(EventDto value, $Res Function(EventDto) _then) = _$EventDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title,@JsonKey(name: 'date_time') DateTime dateTime,@JsonKey(name: 'church_id') int churchId,@JsonKey(name: 'created_by') int createdBy,@JsonKey(name: 'has_points') bool hasPoints, int points,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'repeated_event_id') int? repeatedEventId
});




}
/// @nodoc
class _$EventDtoCopyWithImpl<$Res>
    implements $EventDtoCopyWith<$Res> {
  _$EventDtoCopyWithImpl(this._self, this._then);

  final EventDto _self;
  final $Res Function(EventDto) _then;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? dateTime = null,Object? churchId = null,Object? createdBy = null,Object? hasPoints = null,Object? points = null,Object? imageUrl = freezed,Object? createdAt = null,Object? repeatedEventId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as int,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,hasPoints: null == hasPoints ? _self.hasPoints : hasPoints // ignore: cast_nullable_to_non_nullable
as bool,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,repeatedEventId: freezed == repeatedEventId ? _self.repeatedEventId : repeatedEventId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventDto].
extension EventDtoPatterns on EventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDto value)  $default,){
final _that = this;
switch (_that) {
case _EventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDto value)?  $default,){
final _that = this;
switch (_that) {
case _EventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'date_time')  DateTime dateTime, @JsonKey(name: 'church_id')  int churchId, @JsonKey(name: 'created_by')  int createdBy, @JsonKey(name: 'has_points')  bool hasPoints,  int points, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'repeated_event_id')  int? repeatedEventId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDto() when $default != null:
return $default(_that.id,_that.title,_that.dateTime,_that.churchId,_that.createdBy,_that.hasPoints,_that.points,_that.imageUrl,_that.createdAt,_that.repeatedEventId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'date_time')  DateTime dateTime, @JsonKey(name: 'church_id')  int churchId, @JsonKey(name: 'created_by')  int createdBy, @JsonKey(name: 'has_points')  bool hasPoints,  int points, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'repeated_event_id')  int? repeatedEventId)  $default,) {final _that = this;
switch (_that) {
case _EventDto():
return $default(_that.id,_that.title,_that.dateTime,_that.churchId,_that.createdBy,_that.hasPoints,_that.points,_that.imageUrl,_that.createdAt,_that.repeatedEventId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title, @JsonKey(name: 'date_time')  DateTime dateTime, @JsonKey(name: 'church_id')  int churchId, @JsonKey(name: 'created_by')  int createdBy, @JsonKey(name: 'has_points')  bool hasPoints,  int points, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'repeated_event_id')  int? repeatedEventId)?  $default,) {final _that = this;
switch (_that) {
case _EventDto() when $default != null:
return $default(_that.id,_that.title,_that.dateTime,_that.churchId,_that.createdBy,_that.hasPoints,_that.points,_that.imageUrl,_that.createdAt,_that.repeatedEventId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventDto implements EventDto {
  const _EventDto({required this.id, required this.title, @JsonKey(name: 'date_time') required this.dateTime, @JsonKey(name: 'church_id') required this.churchId, @JsonKey(name: 'created_by') required this.createdBy, @JsonKey(name: 'has_points') required this.hasPoints, required this.points, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'repeated_event_id') this.repeatedEventId});
  factory _EventDto.fromJson(Map<String, dynamic> json) => _$EventDtoFromJson(json);

@override final  int id;
@override final  String title;
@override@JsonKey(name: 'date_time') final  DateTime dateTime;
@override@JsonKey(name: 'church_id') final  int churchId;
@override@JsonKey(name: 'created_by') final  int createdBy;
@override@JsonKey(name: 'has_points') final  bool hasPoints;
@override final  int points;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'repeated_event_id') final  int? repeatedEventId;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDtoCopyWith<_EventDto> get copyWith => __$EventDtoCopyWithImpl<_EventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.dateTime, dateTime) || other.dateTime == dateTime)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.hasPoints, hasPoints) || other.hasPoints == hasPoints)&&(identical(other.points, points) || other.points == points)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.repeatedEventId, repeatedEventId) || other.repeatedEventId == repeatedEventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,dateTime,churchId,createdBy,hasPoints,points,imageUrl,createdAt,repeatedEventId);

@override
String toString() {
  return 'EventDto(id: $id, title: $title, dateTime: $dateTime, churchId: $churchId, createdBy: $createdBy, hasPoints: $hasPoints, points: $points, imageUrl: $imageUrl, createdAt: $createdAt, repeatedEventId: $repeatedEventId)';
}


}

/// @nodoc
abstract mixin class _$EventDtoCopyWith<$Res> implements $EventDtoCopyWith<$Res> {
  factory _$EventDtoCopyWith(_EventDto value, $Res Function(_EventDto) _then) = __$EventDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title,@JsonKey(name: 'date_time') DateTime dateTime,@JsonKey(name: 'church_id') int churchId,@JsonKey(name: 'created_by') int createdBy,@JsonKey(name: 'has_points') bool hasPoints, int points,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'repeated_event_id') int? repeatedEventId
});




}
/// @nodoc
class __$EventDtoCopyWithImpl<$Res>
    implements _$EventDtoCopyWith<$Res> {
  __$EventDtoCopyWithImpl(this._self, this._then);

  final _EventDto _self;
  final $Res Function(_EventDto) _then;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? dateTime = null,Object? churchId = null,Object? createdBy = null,Object? hasPoints = null,Object? points = null,Object? imageUrl = freezed,Object? createdAt = null,Object? repeatedEventId = freezed,}) {
  return _then(_EventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as int,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,hasPoints: null == hasPoints ? _self.hasPoints : hasPoints // ignore: cast_nullable_to_non_nullable
as bool,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,repeatedEventId: freezed == repeatedEventId ? _self.repeatedEventId : repeatedEventId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
