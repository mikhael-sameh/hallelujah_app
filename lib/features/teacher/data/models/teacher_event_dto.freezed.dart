// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeacherEventDto {

 int get id; String get title; String? get description;@JsonKey(name: 'event_date') String get eventDate;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'is_published', defaultValue: false) bool get isPublished;
/// Create a copy of TeacherEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherEventDtoCopyWith<TeacherEventDto> get copyWith => _$TeacherEventDtoCopyWithImpl<TeacherEventDto>(this as TeacherEventDto, _$identity);

  /// Serializes this TeacherEventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherEventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.eventDate, eventDate) || other.eventDate == eventDate)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,eventDate,coverImageUrl,isPublished);

@override
String toString() {
  return 'TeacherEventDto(id: $id, title: $title, description: $description, eventDate: $eventDate, coverImageUrl: $coverImageUrl, isPublished: $isPublished)';
}


}

/// @nodoc
abstract mixin class $TeacherEventDtoCopyWith<$Res>  {
  factory $TeacherEventDtoCopyWith(TeacherEventDto value, $Res Function(TeacherEventDto) _then) = _$TeacherEventDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'event_date') String eventDate,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'is_published', defaultValue: false) bool isPublished
});




}
/// @nodoc
class _$TeacherEventDtoCopyWithImpl<$Res>
    implements $TeacherEventDtoCopyWith<$Res> {
  _$TeacherEventDtoCopyWithImpl(this._self, this._then);

  final TeacherEventDto _self;
  final $Res Function(TeacherEventDto) _then;

/// Create a copy of TeacherEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? eventDate = null,Object? coverImageUrl = freezed,Object? isPublished = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,eventDate: null == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherEventDto].
extension TeacherEventDtoPatterns on TeacherEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherEventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherEventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherEventDto value)  $default,){
final _that = this;
switch (_that) {
case _TeacherEventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherEventDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherEventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'event_date')  String eventDate, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'is_published', defaultValue: false)  bool isPublished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherEventDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.eventDate,_that.coverImageUrl,_that.isPublished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'event_date')  String eventDate, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'is_published', defaultValue: false)  bool isPublished)  $default,) {final _that = this;
switch (_that) {
case _TeacherEventDto():
return $default(_that.id,_that.title,_that.description,_that.eventDate,_that.coverImageUrl,_that.isPublished);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? description, @JsonKey(name: 'event_date')  String eventDate, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'is_published', defaultValue: false)  bool isPublished)?  $default,) {final _that = this;
switch (_that) {
case _TeacherEventDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.eventDate,_that.coverImageUrl,_that.isPublished);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherEventDto implements TeacherEventDto {
  const _TeacherEventDto({required this.id, required this.title, this.description, @JsonKey(name: 'event_date') required this.eventDate, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'is_published', defaultValue: false) required this.isPublished});
  factory _TeacherEventDto.fromJson(Map<String, dynamic> json) => _$TeacherEventDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String? description;
@override@JsonKey(name: 'event_date') final  String eventDate;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'is_published', defaultValue: false) final  bool isPublished;

/// Create a copy of TeacherEventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherEventDtoCopyWith<_TeacherEventDto> get copyWith => __$TeacherEventDtoCopyWithImpl<_TeacherEventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherEventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherEventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.eventDate, eventDate) || other.eventDate == eventDate)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,eventDate,coverImageUrl,isPublished);

@override
String toString() {
  return 'TeacherEventDto(id: $id, title: $title, description: $description, eventDate: $eventDate, coverImageUrl: $coverImageUrl, isPublished: $isPublished)';
}


}

/// @nodoc
abstract mixin class _$TeacherEventDtoCopyWith<$Res> implements $TeacherEventDtoCopyWith<$Res> {
  factory _$TeacherEventDtoCopyWith(_TeacherEventDto value, $Res Function(_TeacherEventDto) _then) = __$TeacherEventDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'event_date') String eventDate,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'is_published', defaultValue: false) bool isPublished
});




}
/// @nodoc
class __$TeacherEventDtoCopyWithImpl<$Res>
    implements _$TeacherEventDtoCopyWith<$Res> {
  __$TeacherEventDtoCopyWithImpl(this._self, this._then);

  final _TeacherEventDto _self;
  final $Res Function(_TeacherEventDto) _then;

/// Create a copy of TeacherEventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? eventDate = null,Object? coverImageUrl = freezed,Object? isPublished = null,}) {
  return _then(_TeacherEventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,eventDate: null == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
