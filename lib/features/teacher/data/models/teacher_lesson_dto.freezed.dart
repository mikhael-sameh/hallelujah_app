// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_lesson_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeacherLessonDto {

 int get id; String get title; String? get description; String? get content;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'watcher_count', defaultValue: 0) int get watcherCount;
/// Create a copy of TeacherLessonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherLessonDtoCopyWith<TeacherLessonDto> get copyWith => _$TeacherLessonDtoCopyWithImpl<TeacherLessonDto>(this as TeacherLessonDto, _$identity);

  /// Serializes this TeacherLessonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherLessonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.content, content) || other.content == content)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.watcherCount, watcherCount) || other.watcherCount == watcherCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,content,coverImageUrl,watcherCount);

@override
String toString() {
  return 'TeacherLessonDto(id: $id, title: $title, description: $description, content: $content, coverImageUrl: $coverImageUrl, watcherCount: $watcherCount)';
}


}

/// @nodoc
abstract mixin class $TeacherLessonDtoCopyWith<$Res>  {
  factory $TeacherLessonDtoCopyWith(TeacherLessonDto value, $Res Function(TeacherLessonDto) _then) = _$TeacherLessonDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? description, String? content,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'watcher_count', defaultValue: 0) int watcherCount
});




}
/// @nodoc
class _$TeacherLessonDtoCopyWithImpl<$Res>
    implements $TeacherLessonDtoCopyWith<$Res> {
  _$TeacherLessonDtoCopyWithImpl(this._self, this._then);

  final TeacherLessonDto _self;
  final $Res Function(TeacherLessonDto) _then;

/// Create a copy of TeacherLessonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? content = freezed,Object? coverImageUrl = freezed,Object? watcherCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,watcherCount: null == watcherCount ? _self.watcherCount : watcherCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherLessonDto].
extension TeacherLessonDtoPatterns on TeacherLessonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherLessonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherLessonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherLessonDto value)  $default,){
final _that = this;
switch (_that) {
case _TeacherLessonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherLessonDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherLessonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? description,  String? content, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'watcher_count', defaultValue: 0)  int watcherCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherLessonDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.content,_that.coverImageUrl,_that.watcherCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? description,  String? content, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'watcher_count', defaultValue: 0)  int watcherCount)  $default,) {final _that = this;
switch (_that) {
case _TeacherLessonDto():
return $default(_that.id,_that.title,_that.description,_that.content,_that.coverImageUrl,_that.watcherCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? description,  String? content, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'watcher_count', defaultValue: 0)  int watcherCount)?  $default,) {final _that = this;
switch (_that) {
case _TeacherLessonDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.content,_that.coverImageUrl,_that.watcherCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherLessonDto implements TeacherLessonDto {
  const _TeacherLessonDto({required this.id, required this.title, this.description, this.content, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'watcher_count', defaultValue: 0) required this.watcherCount});
  factory _TeacherLessonDto.fromJson(Map<String, dynamic> json) => _$TeacherLessonDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String? description;
@override final  String? content;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'watcher_count', defaultValue: 0) final  int watcherCount;

/// Create a copy of TeacherLessonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherLessonDtoCopyWith<_TeacherLessonDto> get copyWith => __$TeacherLessonDtoCopyWithImpl<_TeacherLessonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherLessonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherLessonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.content, content) || other.content == content)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.watcherCount, watcherCount) || other.watcherCount == watcherCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,content,coverImageUrl,watcherCount);

@override
String toString() {
  return 'TeacherLessonDto(id: $id, title: $title, description: $description, content: $content, coverImageUrl: $coverImageUrl, watcherCount: $watcherCount)';
}


}

/// @nodoc
abstract mixin class _$TeacherLessonDtoCopyWith<$Res> implements $TeacherLessonDtoCopyWith<$Res> {
  factory _$TeacherLessonDtoCopyWith(_TeacherLessonDto value, $Res Function(_TeacherLessonDto) _then) = __$TeacherLessonDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? description, String? content,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'watcher_count', defaultValue: 0) int watcherCount
});




}
/// @nodoc
class __$TeacherLessonDtoCopyWithImpl<$Res>
    implements _$TeacherLessonDtoCopyWith<$Res> {
  __$TeacherLessonDtoCopyWithImpl(this._self, this._then);

  final _TeacherLessonDto _self;
  final $Res Function(_TeacherLessonDto) _then;

/// Create a copy of TeacherLessonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? content = freezed,Object? coverImageUrl = freezed,Object? watcherCount = null,}) {
  return _then(_TeacherLessonDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,watcherCount: null == watcherCount ? _self.watcherCount : watcherCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
