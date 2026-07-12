// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_quiz_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeacherQuizDto {

 int get id; String get title; String? get description;@JsonKey(name: 'total_questions', defaultValue: 0) int get totalQuestions;@JsonKey(name: 'is_published', defaultValue: false) bool get isPublished;
/// Create a copy of TeacherQuizDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherQuizDtoCopyWith<TeacherQuizDto> get copyWith => _$TeacherQuizDtoCopyWithImpl<TeacherQuizDto>(this as TeacherQuizDto, _$identity);

  /// Serializes this TeacherQuizDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherQuizDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,totalQuestions,isPublished);

@override
String toString() {
  return 'TeacherQuizDto(id: $id, title: $title, description: $description, totalQuestions: $totalQuestions, isPublished: $isPublished)';
}


}

/// @nodoc
abstract mixin class $TeacherQuizDtoCopyWith<$Res>  {
  factory $TeacherQuizDtoCopyWith(TeacherQuizDto value, $Res Function(TeacherQuizDto) _then) = _$TeacherQuizDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'total_questions', defaultValue: 0) int totalQuestions,@JsonKey(name: 'is_published', defaultValue: false) bool isPublished
});




}
/// @nodoc
class _$TeacherQuizDtoCopyWithImpl<$Res>
    implements $TeacherQuizDtoCopyWith<$Res> {
  _$TeacherQuizDtoCopyWithImpl(this._self, this._then);

  final TeacherQuizDto _self;
  final $Res Function(TeacherQuizDto) _then;

/// Create a copy of TeacherQuizDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? totalQuestions = null,Object? isPublished = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherQuizDto].
extension TeacherQuizDtoPatterns on TeacherQuizDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherQuizDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherQuizDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherQuizDto value)  $default,){
final _that = this;
switch (_that) {
case _TeacherQuizDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherQuizDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherQuizDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'total_questions', defaultValue: 0)  int totalQuestions, @JsonKey(name: 'is_published', defaultValue: false)  bool isPublished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherQuizDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.totalQuestions,_that.isPublished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'total_questions', defaultValue: 0)  int totalQuestions, @JsonKey(name: 'is_published', defaultValue: false)  bool isPublished)  $default,) {final _that = this;
switch (_that) {
case _TeacherQuizDto():
return $default(_that.id,_that.title,_that.description,_that.totalQuestions,_that.isPublished);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? description, @JsonKey(name: 'total_questions', defaultValue: 0)  int totalQuestions, @JsonKey(name: 'is_published', defaultValue: false)  bool isPublished)?  $default,) {final _that = this;
switch (_that) {
case _TeacherQuizDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.totalQuestions,_that.isPublished);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherQuizDto implements TeacherQuizDto {
  const _TeacherQuizDto({required this.id, required this.title, this.description, @JsonKey(name: 'total_questions', defaultValue: 0) required this.totalQuestions, @JsonKey(name: 'is_published', defaultValue: false) required this.isPublished});
  factory _TeacherQuizDto.fromJson(Map<String, dynamic> json) => _$TeacherQuizDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String? description;
@override@JsonKey(name: 'total_questions', defaultValue: 0) final  int totalQuestions;
@override@JsonKey(name: 'is_published', defaultValue: false) final  bool isPublished;

/// Create a copy of TeacherQuizDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherQuizDtoCopyWith<_TeacherQuizDto> get copyWith => __$TeacherQuizDtoCopyWithImpl<_TeacherQuizDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherQuizDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherQuizDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,totalQuestions,isPublished);

@override
String toString() {
  return 'TeacherQuizDto(id: $id, title: $title, description: $description, totalQuestions: $totalQuestions, isPublished: $isPublished)';
}


}

/// @nodoc
abstract mixin class _$TeacherQuizDtoCopyWith<$Res> implements $TeacherQuizDtoCopyWith<$Res> {
  factory _$TeacherQuizDtoCopyWith(_TeacherQuizDto value, $Res Function(_TeacherQuizDto) _then) = __$TeacherQuizDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'total_questions', defaultValue: 0) int totalQuestions,@JsonKey(name: 'is_published', defaultValue: false) bool isPublished
});




}
/// @nodoc
class __$TeacherQuizDtoCopyWithImpl<$Res>
    implements _$TeacherQuizDtoCopyWith<$Res> {
  __$TeacherQuizDtoCopyWithImpl(this._self, this._then);

  final _TeacherQuizDto _self;
  final $Res Function(_TeacherQuizDto) _then;

/// Create a copy of TeacherQuizDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? totalQuestions = null,Object? isPublished = null,}) {
  return _then(_TeacherQuizDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
