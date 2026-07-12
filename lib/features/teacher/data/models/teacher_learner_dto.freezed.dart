// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_learner_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeacherLearnerDto {

 int get id; String get username; String get email;@JsonKey(name: 'total_points', defaultValue: 0) int get totalPoints;@JsonKey(name: 'current_streak', defaultValue: 0) int get currentStreak;@JsonKey(name: 'profile_image_url') String? get profileImageUrl;
/// Create a copy of TeacherLearnerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherLearnerDtoCopyWith<TeacherLearnerDto> get copyWith => _$TeacherLearnerDtoCopyWithImpl<TeacherLearnerDto>(this as TeacherLearnerDto, _$identity);

  /// Serializes this TeacherLearnerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherLearnerDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.totalPoints, totalPoints) || other.totalPoints == totalPoints)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,totalPoints,currentStreak,profileImageUrl);

@override
String toString() {
  return 'TeacherLearnerDto(id: $id, username: $username, email: $email, totalPoints: $totalPoints, currentStreak: $currentStreak, profileImageUrl: $profileImageUrl)';
}


}

/// @nodoc
abstract mixin class $TeacherLearnerDtoCopyWith<$Res>  {
  factory $TeacherLearnerDtoCopyWith(TeacherLearnerDto value, $Res Function(TeacherLearnerDto) _then) = _$TeacherLearnerDtoCopyWithImpl;
@useResult
$Res call({
 int id, String username, String email,@JsonKey(name: 'total_points', defaultValue: 0) int totalPoints,@JsonKey(name: 'current_streak', defaultValue: 0) int currentStreak,@JsonKey(name: 'profile_image_url') String? profileImageUrl
});




}
/// @nodoc
class _$TeacherLearnerDtoCopyWithImpl<$Res>
    implements $TeacherLearnerDtoCopyWith<$Res> {
  _$TeacherLearnerDtoCopyWithImpl(this._self, this._then);

  final TeacherLearnerDto _self;
  final $Res Function(TeacherLearnerDto) _then;

/// Create a copy of TeacherLearnerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = null,Object? totalPoints = null,Object? currentStreak = null,Object? profileImageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,totalPoints: null == totalPoints ? _self.totalPoints : totalPoints // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherLearnerDto].
extension TeacherLearnerDtoPatterns on TeacherLearnerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherLearnerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherLearnerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherLearnerDto value)  $default,){
final _that = this;
switch (_that) {
case _TeacherLearnerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherLearnerDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherLearnerDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String email, @JsonKey(name: 'total_points', defaultValue: 0)  int totalPoints, @JsonKey(name: 'current_streak', defaultValue: 0)  int currentStreak, @JsonKey(name: 'profile_image_url')  String? profileImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherLearnerDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.totalPoints,_that.currentStreak,_that.profileImageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String email, @JsonKey(name: 'total_points', defaultValue: 0)  int totalPoints, @JsonKey(name: 'current_streak', defaultValue: 0)  int currentStreak, @JsonKey(name: 'profile_image_url')  String? profileImageUrl)  $default,) {final _that = this;
switch (_that) {
case _TeacherLearnerDto():
return $default(_that.id,_that.username,_that.email,_that.totalPoints,_that.currentStreak,_that.profileImageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String email, @JsonKey(name: 'total_points', defaultValue: 0)  int totalPoints, @JsonKey(name: 'current_streak', defaultValue: 0)  int currentStreak, @JsonKey(name: 'profile_image_url')  String? profileImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _TeacherLearnerDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.totalPoints,_that.currentStreak,_that.profileImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherLearnerDto implements TeacherLearnerDto {
  const _TeacherLearnerDto({required this.id, required this.username, required this.email, @JsonKey(name: 'total_points', defaultValue: 0) required this.totalPoints, @JsonKey(name: 'current_streak', defaultValue: 0) required this.currentStreak, @JsonKey(name: 'profile_image_url') this.profileImageUrl});
  factory _TeacherLearnerDto.fromJson(Map<String, dynamic> json) => _$TeacherLearnerDtoFromJson(json);

@override final  int id;
@override final  String username;
@override final  String email;
@override@JsonKey(name: 'total_points', defaultValue: 0) final  int totalPoints;
@override@JsonKey(name: 'current_streak', defaultValue: 0) final  int currentStreak;
@override@JsonKey(name: 'profile_image_url') final  String? profileImageUrl;

/// Create a copy of TeacherLearnerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherLearnerDtoCopyWith<_TeacherLearnerDto> get copyWith => __$TeacherLearnerDtoCopyWithImpl<_TeacherLearnerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherLearnerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherLearnerDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.totalPoints, totalPoints) || other.totalPoints == totalPoints)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,totalPoints,currentStreak,profileImageUrl);

@override
String toString() {
  return 'TeacherLearnerDto(id: $id, username: $username, email: $email, totalPoints: $totalPoints, currentStreak: $currentStreak, profileImageUrl: $profileImageUrl)';
}


}

/// @nodoc
abstract mixin class _$TeacherLearnerDtoCopyWith<$Res> implements $TeacherLearnerDtoCopyWith<$Res> {
  factory _$TeacherLearnerDtoCopyWith(_TeacherLearnerDto value, $Res Function(_TeacherLearnerDto) _then) = __$TeacherLearnerDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String email,@JsonKey(name: 'total_points', defaultValue: 0) int totalPoints,@JsonKey(name: 'current_streak', defaultValue: 0) int currentStreak,@JsonKey(name: 'profile_image_url') String? profileImageUrl
});




}
/// @nodoc
class __$TeacherLearnerDtoCopyWithImpl<$Res>
    implements _$TeacherLearnerDtoCopyWith<$Res> {
  __$TeacherLearnerDtoCopyWithImpl(this._self, this._then);

  final _TeacherLearnerDto _self;
  final $Res Function(_TeacherLearnerDto) _then;

/// Create a copy of TeacherLearnerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = null,Object? totalPoints = null,Object? currentStreak = null,Object? profileImageUrl = freezed,}) {
  return _then(_TeacherLearnerDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,totalPoints: null == totalPoints ? _self.totalPoints : totalPoints // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
