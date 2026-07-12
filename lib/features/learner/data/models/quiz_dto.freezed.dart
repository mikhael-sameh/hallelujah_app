// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuizDto {

 int get id;@JsonKey(name: 'church_id') int get churchId; String get title;@JsonKey(name: 'quiz_url') String get quizUrl;@JsonKey(name: 'total_score') int get totalScore;@JsonKey(name: 'has_points') bool get hasPoints; int get points;@JsonKey(name: 'open_at') DateTime get openAt;@JsonKey(name: 'close_at') DateTime get closeAt; double get duration;@JsonKey(name: 'created_by') int get createdBy;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of QuizDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizDtoCopyWith<QuizDto> get copyWith => _$QuizDtoCopyWithImpl<QuizDto>(this as QuizDto, _$identity);

  /// Serializes this QuizDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizDto&&(identical(other.id, id) || other.id == id)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.title, title) || other.title == title)&&(identical(other.quizUrl, quizUrl) || other.quizUrl == quizUrl)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.hasPoints, hasPoints) || other.hasPoints == hasPoints)&&(identical(other.points, points) || other.points == points)&&(identical(other.openAt, openAt) || other.openAt == openAt)&&(identical(other.closeAt, closeAt) || other.closeAt == closeAt)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,churchId,title,quizUrl,totalScore,hasPoints,points,openAt,closeAt,duration,createdBy,createdAt);

@override
String toString() {
  return 'QuizDto(id: $id, churchId: $churchId, title: $title, quizUrl: $quizUrl, totalScore: $totalScore, hasPoints: $hasPoints, points: $points, openAt: $openAt, closeAt: $closeAt, duration: $duration, createdBy: $createdBy, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $QuizDtoCopyWith<$Res>  {
  factory $QuizDtoCopyWith(QuizDto value, $Res Function(QuizDto) _then) = _$QuizDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'church_id') int churchId, String title,@JsonKey(name: 'quiz_url') String quizUrl,@JsonKey(name: 'total_score') int totalScore,@JsonKey(name: 'has_points') bool hasPoints, int points,@JsonKey(name: 'open_at') DateTime openAt,@JsonKey(name: 'close_at') DateTime closeAt, double duration,@JsonKey(name: 'created_by') int createdBy,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$QuizDtoCopyWithImpl<$Res>
    implements $QuizDtoCopyWith<$Res> {
  _$QuizDtoCopyWithImpl(this._self, this._then);

  final QuizDto _self;
  final $Res Function(QuizDto) _then;

/// Create a copy of QuizDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? churchId = null,Object? title = null,Object? quizUrl = null,Object? totalScore = null,Object? hasPoints = null,Object? points = null,Object? openAt = null,Object? closeAt = null,Object? duration = null,Object? createdBy = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,quizUrl: null == quizUrl ? _self.quizUrl : quizUrl // ignore: cast_nullable_to_non_nullable
as String,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,hasPoints: null == hasPoints ? _self.hasPoints : hasPoints // ignore: cast_nullable_to_non_nullable
as bool,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,openAt: null == openAt ? _self.openAt : openAt // ignore: cast_nullable_to_non_nullable
as DateTime,closeAt: null == closeAt ? _self.closeAt : closeAt // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizDto].
extension QuizDtoPatterns on QuizDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizDto value)  $default,){
final _that = this;
switch (_that) {
case _QuizDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizDto value)?  $default,){
final _that = this;
switch (_that) {
case _QuizDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'church_id')  int churchId,  String title, @JsonKey(name: 'quiz_url')  String quizUrl, @JsonKey(name: 'total_score')  int totalScore, @JsonKey(name: 'has_points')  bool hasPoints,  int points, @JsonKey(name: 'open_at')  DateTime openAt, @JsonKey(name: 'close_at')  DateTime closeAt,  double duration, @JsonKey(name: 'created_by')  int createdBy, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizDto() when $default != null:
return $default(_that.id,_that.churchId,_that.title,_that.quizUrl,_that.totalScore,_that.hasPoints,_that.points,_that.openAt,_that.closeAt,_that.duration,_that.createdBy,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'church_id')  int churchId,  String title, @JsonKey(name: 'quiz_url')  String quizUrl, @JsonKey(name: 'total_score')  int totalScore, @JsonKey(name: 'has_points')  bool hasPoints,  int points, @JsonKey(name: 'open_at')  DateTime openAt, @JsonKey(name: 'close_at')  DateTime closeAt,  double duration, @JsonKey(name: 'created_by')  int createdBy, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _QuizDto():
return $default(_that.id,_that.churchId,_that.title,_that.quizUrl,_that.totalScore,_that.hasPoints,_that.points,_that.openAt,_that.closeAt,_that.duration,_that.createdBy,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'church_id')  int churchId,  String title, @JsonKey(name: 'quiz_url')  String quizUrl, @JsonKey(name: 'total_score')  int totalScore, @JsonKey(name: 'has_points')  bool hasPoints,  int points, @JsonKey(name: 'open_at')  DateTime openAt, @JsonKey(name: 'close_at')  DateTime closeAt,  double duration, @JsonKey(name: 'created_by')  int createdBy, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _QuizDto() when $default != null:
return $default(_that.id,_that.churchId,_that.title,_that.quizUrl,_that.totalScore,_that.hasPoints,_that.points,_that.openAt,_that.closeAt,_that.duration,_that.createdBy,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizDto implements QuizDto {
  const _QuizDto({required this.id, @JsonKey(name: 'church_id') required this.churchId, required this.title, @JsonKey(name: 'quiz_url') required this.quizUrl, @JsonKey(name: 'total_score') required this.totalScore, @JsonKey(name: 'has_points') required this.hasPoints, required this.points, @JsonKey(name: 'open_at') required this.openAt, @JsonKey(name: 'close_at') required this.closeAt, required this.duration, @JsonKey(name: 'created_by') required this.createdBy, @JsonKey(name: 'created_at') required this.createdAt});
  factory _QuizDto.fromJson(Map<String, dynamic> json) => _$QuizDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'church_id') final  int churchId;
@override final  String title;
@override@JsonKey(name: 'quiz_url') final  String quizUrl;
@override@JsonKey(name: 'total_score') final  int totalScore;
@override@JsonKey(name: 'has_points') final  bool hasPoints;
@override final  int points;
@override@JsonKey(name: 'open_at') final  DateTime openAt;
@override@JsonKey(name: 'close_at') final  DateTime closeAt;
@override final  double duration;
@override@JsonKey(name: 'created_by') final  int createdBy;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of QuizDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizDtoCopyWith<_QuizDto> get copyWith => __$QuizDtoCopyWithImpl<_QuizDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizDto&&(identical(other.id, id) || other.id == id)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.title, title) || other.title == title)&&(identical(other.quizUrl, quizUrl) || other.quizUrl == quizUrl)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.hasPoints, hasPoints) || other.hasPoints == hasPoints)&&(identical(other.points, points) || other.points == points)&&(identical(other.openAt, openAt) || other.openAt == openAt)&&(identical(other.closeAt, closeAt) || other.closeAt == closeAt)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,churchId,title,quizUrl,totalScore,hasPoints,points,openAt,closeAt,duration,createdBy,createdAt);

@override
String toString() {
  return 'QuizDto(id: $id, churchId: $churchId, title: $title, quizUrl: $quizUrl, totalScore: $totalScore, hasPoints: $hasPoints, points: $points, openAt: $openAt, closeAt: $closeAt, duration: $duration, createdBy: $createdBy, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$QuizDtoCopyWith<$Res> implements $QuizDtoCopyWith<$Res> {
  factory _$QuizDtoCopyWith(_QuizDto value, $Res Function(_QuizDto) _then) = __$QuizDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'church_id') int churchId, String title,@JsonKey(name: 'quiz_url') String quizUrl,@JsonKey(name: 'total_score') int totalScore,@JsonKey(name: 'has_points') bool hasPoints, int points,@JsonKey(name: 'open_at') DateTime openAt,@JsonKey(name: 'close_at') DateTime closeAt, double duration,@JsonKey(name: 'created_by') int createdBy,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$QuizDtoCopyWithImpl<$Res>
    implements _$QuizDtoCopyWith<$Res> {
  __$QuizDtoCopyWithImpl(this._self, this._then);

  final _QuizDto _self;
  final $Res Function(_QuizDto) _then;

/// Create a copy of QuizDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? churchId = null,Object? title = null,Object? quizUrl = null,Object? totalScore = null,Object? hasPoints = null,Object? points = null,Object? openAt = null,Object? closeAt = null,Object? duration = null,Object? createdBy = null,Object? createdAt = null,}) {
  return _then(_QuizDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,quizUrl: null == quizUrl ? _self.quizUrl : quizUrl // ignore: cast_nullable_to_non_nullable
as String,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,hasPoints: null == hasPoints ? _self.hasPoints : hasPoints // ignore: cast_nullable_to_non_nullable
as bool,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,openAt: null == openAt ? _self.openAt : openAt // ignore: cast_nullable_to_non_nullable
as DateTime,closeAt: null == closeAt ? _self.closeAt : closeAt // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
