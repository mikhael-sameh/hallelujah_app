// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_ban_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminBanDto {

 int get id;@JsonKey(name: 'user_id') int get userId; String get username; String get reason;@JsonKey(name: 'expires_at') String get expiresAt;@JsonKey(name: 'is_active', defaultValue: true) bool get isActive;
/// Create a copy of AdminBanDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminBanDtoCopyWith<AdminBanDto> get copyWith => _$AdminBanDtoCopyWithImpl<AdminBanDto>(this as AdminBanDto, _$identity);

  /// Serializes this AdminBanDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminBanDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,username,reason,expiresAt,isActive);

@override
String toString() {
  return 'AdminBanDto(id: $id, userId: $userId, username: $username, reason: $reason, expiresAt: $expiresAt, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $AdminBanDtoCopyWith<$Res>  {
  factory $AdminBanDtoCopyWith(AdminBanDto value, $Res Function(AdminBanDto) _then) = _$AdminBanDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'user_id') int userId, String username, String reason,@JsonKey(name: 'expires_at') String expiresAt,@JsonKey(name: 'is_active', defaultValue: true) bool isActive
});




}
/// @nodoc
class _$AdminBanDtoCopyWithImpl<$Res>
    implements $AdminBanDtoCopyWith<$Res> {
  _$AdminBanDtoCopyWithImpl(this._self, this._then);

  final AdminBanDto _self;
  final $Res Function(AdminBanDto) _then;

/// Create a copy of AdminBanDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? username = null,Object? reason = null,Object? expiresAt = null,Object? isActive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminBanDto].
extension AdminBanDtoPatterns on AdminBanDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminBanDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminBanDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminBanDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminBanDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminBanDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminBanDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'user_id')  int userId,  String username,  String reason, @JsonKey(name: 'expires_at')  String expiresAt, @JsonKey(name: 'is_active', defaultValue: true)  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminBanDto() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.reason,_that.expiresAt,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'user_id')  int userId,  String username,  String reason, @JsonKey(name: 'expires_at')  String expiresAt, @JsonKey(name: 'is_active', defaultValue: true)  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _AdminBanDto():
return $default(_that.id,_that.userId,_that.username,_that.reason,_that.expiresAt,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'user_id')  int userId,  String username,  String reason, @JsonKey(name: 'expires_at')  String expiresAt, @JsonKey(name: 'is_active', defaultValue: true)  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _AdminBanDto() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.reason,_that.expiresAt,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminBanDto implements AdminBanDto {
  const _AdminBanDto({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.username, required this.reason, @JsonKey(name: 'expires_at') required this.expiresAt, @JsonKey(name: 'is_active', defaultValue: true) required this.isActive});
  factory _AdminBanDto.fromJson(Map<String, dynamic> json) => _$AdminBanDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'user_id') final  int userId;
@override final  String username;
@override final  String reason;
@override@JsonKey(name: 'expires_at') final  String expiresAt;
@override@JsonKey(name: 'is_active', defaultValue: true) final  bool isActive;

/// Create a copy of AdminBanDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminBanDtoCopyWith<_AdminBanDto> get copyWith => __$AdminBanDtoCopyWithImpl<_AdminBanDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminBanDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminBanDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,username,reason,expiresAt,isActive);

@override
String toString() {
  return 'AdminBanDto(id: $id, userId: $userId, username: $username, reason: $reason, expiresAt: $expiresAt, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$AdminBanDtoCopyWith<$Res> implements $AdminBanDtoCopyWith<$Res> {
  factory _$AdminBanDtoCopyWith(_AdminBanDto value, $Res Function(_AdminBanDto) _then) = __$AdminBanDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'user_id') int userId, String username, String reason,@JsonKey(name: 'expires_at') String expiresAt,@JsonKey(name: 'is_active', defaultValue: true) bool isActive
});




}
/// @nodoc
class __$AdminBanDtoCopyWithImpl<$Res>
    implements _$AdminBanDtoCopyWith<$Res> {
  __$AdminBanDtoCopyWithImpl(this._self, this._then);

  final _AdminBanDto _self;
  final $Res Function(_AdminBanDto) _then;

/// Create a copy of AdminBanDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? username = null,Object? reason = null,Object? expiresAt = null,Object? isActive = null,}) {
  return _then(_AdminBanDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
