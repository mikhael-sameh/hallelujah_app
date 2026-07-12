// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminUserDto {

 int get id; String get username; String get email; String get role;@JsonKey(name: 'is_banned', defaultValue: false) bool get isBanned;@JsonKey(name: 'church_id') int? get churchId;
/// Create a copy of AdminUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminUserDtoCopyWith<AdminUserDto> get copyWith => _$AdminUserDtoCopyWithImpl<AdminUserDto>(this as AdminUserDto, _$identity);

  /// Serializes this AdminUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isBanned, isBanned) || other.isBanned == isBanned)&&(identical(other.churchId, churchId) || other.churchId == churchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,role,isBanned,churchId);

@override
String toString() {
  return 'AdminUserDto(id: $id, username: $username, email: $email, role: $role, isBanned: $isBanned, churchId: $churchId)';
}


}

/// @nodoc
abstract mixin class $AdminUserDtoCopyWith<$Res>  {
  factory $AdminUserDtoCopyWith(AdminUserDto value, $Res Function(AdminUserDto) _then) = _$AdminUserDtoCopyWithImpl;
@useResult
$Res call({
 int id, String username, String email, String role,@JsonKey(name: 'is_banned', defaultValue: false) bool isBanned,@JsonKey(name: 'church_id') int? churchId
});




}
/// @nodoc
class _$AdminUserDtoCopyWithImpl<$Res>
    implements $AdminUserDtoCopyWith<$Res> {
  _$AdminUserDtoCopyWithImpl(this._self, this._then);

  final AdminUserDto _self;
  final $Res Function(AdminUserDto) _then;

/// Create a copy of AdminUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = null,Object? role = null,Object? isBanned = null,Object? churchId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,isBanned: null == isBanned ? _self.isBanned : isBanned // ignore: cast_nullable_to_non_nullable
as bool,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminUserDto].
extension AdminUserDtoPatterns on AdminUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminUserDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String email,  String role, @JsonKey(name: 'is_banned', defaultValue: false)  bool isBanned, @JsonKey(name: 'church_id')  int? churchId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminUserDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.role,_that.isBanned,_that.churchId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String email,  String role, @JsonKey(name: 'is_banned', defaultValue: false)  bool isBanned, @JsonKey(name: 'church_id')  int? churchId)  $default,) {final _that = this;
switch (_that) {
case _AdminUserDto():
return $default(_that.id,_that.username,_that.email,_that.role,_that.isBanned,_that.churchId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String email,  String role, @JsonKey(name: 'is_banned', defaultValue: false)  bool isBanned, @JsonKey(name: 'church_id')  int? churchId)?  $default,) {final _that = this;
switch (_that) {
case _AdminUserDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.role,_that.isBanned,_that.churchId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminUserDto implements AdminUserDto {
  const _AdminUserDto({required this.id, required this.username, required this.email, required this.role, @JsonKey(name: 'is_banned', defaultValue: false) required this.isBanned, @JsonKey(name: 'church_id') this.churchId});
  factory _AdminUserDto.fromJson(Map<String, dynamic> json) => _$AdminUserDtoFromJson(json);

@override final  int id;
@override final  String username;
@override final  String email;
@override final  String role;
@override@JsonKey(name: 'is_banned', defaultValue: false) final  bool isBanned;
@override@JsonKey(name: 'church_id') final  int? churchId;

/// Create a copy of AdminUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminUserDtoCopyWith<_AdminUserDto> get copyWith => __$AdminUserDtoCopyWithImpl<_AdminUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isBanned, isBanned) || other.isBanned == isBanned)&&(identical(other.churchId, churchId) || other.churchId == churchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,role,isBanned,churchId);

@override
String toString() {
  return 'AdminUserDto(id: $id, username: $username, email: $email, role: $role, isBanned: $isBanned, churchId: $churchId)';
}


}

/// @nodoc
abstract mixin class _$AdminUserDtoCopyWith<$Res> implements $AdminUserDtoCopyWith<$Res> {
  factory _$AdminUserDtoCopyWith(_AdminUserDto value, $Res Function(_AdminUserDto) _then) = __$AdminUserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String email, String role,@JsonKey(name: 'is_banned', defaultValue: false) bool isBanned,@JsonKey(name: 'church_id') int? churchId
});




}
/// @nodoc
class __$AdminUserDtoCopyWithImpl<$Res>
    implements _$AdminUserDtoCopyWith<$Res> {
  __$AdminUserDtoCopyWithImpl(this._self, this._then);

  final _AdminUserDto _self;
  final $Res Function(_AdminUserDto) _then;

/// Create a copy of AdminUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = null,Object? role = null,Object? isBanned = null,Object? churchId = freezed,}) {
  return _then(_AdminUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,isBanned: null == isBanned ? _self.isBanned : isBanned // ignore: cast_nullable_to_non_nullable
as bool,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
