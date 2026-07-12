// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_church_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminChurchDto {

 int get id; String get name; String get location; String? get description;@JsonKey(name: 'is_verified', defaultValue: false) bool get isVerified;@JsonKey(name: 'member_count', defaultValue: 0) int get memberCount;
/// Create a copy of AdminChurchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminChurchDtoCopyWith<AdminChurchDto> get copyWith => _$AdminChurchDtoCopyWithImpl<AdminChurchDto>(this as AdminChurchDto, _$identity);

  /// Serializes this AdminChurchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChurchDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,location,description,isVerified,memberCount);

@override
String toString() {
  return 'AdminChurchDto(id: $id, name: $name, location: $location, description: $description, isVerified: $isVerified, memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class $AdminChurchDtoCopyWith<$Res>  {
  factory $AdminChurchDtoCopyWith(AdminChurchDto value, $Res Function(AdminChurchDto) _then) = _$AdminChurchDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String location, String? description,@JsonKey(name: 'is_verified', defaultValue: false) bool isVerified,@JsonKey(name: 'member_count', defaultValue: 0) int memberCount
});




}
/// @nodoc
class _$AdminChurchDtoCopyWithImpl<$Res>
    implements $AdminChurchDtoCopyWith<$Res> {
  _$AdminChurchDtoCopyWithImpl(this._self, this._then);

  final AdminChurchDto _self;
  final $Res Function(AdminChurchDto) _then;

/// Create a copy of AdminChurchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? location = null,Object? description = freezed,Object? isVerified = null,Object? memberCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminChurchDto].
extension AdminChurchDtoPatterns on AdminChurchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminChurchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminChurchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminChurchDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminChurchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminChurchDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminChurchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String location,  String? description, @JsonKey(name: 'is_verified', defaultValue: false)  bool isVerified, @JsonKey(name: 'member_count', defaultValue: 0)  int memberCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminChurchDto() when $default != null:
return $default(_that.id,_that.name,_that.location,_that.description,_that.isVerified,_that.memberCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String location,  String? description, @JsonKey(name: 'is_verified', defaultValue: false)  bool isVerified, @JsonKey(name: 'member_count', defaultValue: 0)  int memberCount)  $default,) {final _that = this;
switch (_that) {
case _AdminChurchDto():
return $default(_that.id,_that.name,_that.location,_that.description,_that.isVerified,_that.memberCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String location,  String? description, @JsonKey(name: 'is_verified', defaultValue: false)  bool isVerified, @JsonKey(name: 'member_count', defaultValue: 0)  int memberCount)?  $default,) {final _that = this;
switch (_that) {
case _AdminChurchDto() when $default != null:
return $default(_that.id,_that.name,_that.location,_that.description,_that.isVerified,_that.memberCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminChurchDto implements AdminChurchDto {
  const _AdminChurchDto({required this.id, required this.name, required this.location, this.description, @JsonKey(name: 'is_verified', defaultValue: false) required this.isVerified, @JsonKey(name: 'member_count', defaultValue: 0) required this.memberCount});
  factory _AdminChurchDto.fromJson(Map<String, dynamic> json) => _$AdminChurchDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String location;
@override final  String? description;
@override@JsonKey(name: 'is_verified', defaultValue: false) final  bool isVerified;
@override@JsonKey(name: 'member_count', defaultValue: 0) final  int memberCount;

/// Create a copy of AdminChurchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminChurchDtoCopyWith<_AdminChurchDto> get copyWith => __$AdminChurchDtoCopyWithImpl<_AdminChurchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminChurchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminChurchDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,location,description,isVerified,memberCount);

@override
String toString() {
  return 'AdminChurchDto(id: $id, name: $name, location: $location, description: $description, isVerified: $isVerified, memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class _$AdminChurchDtoCopyWith<$Res> implements $AdminChurchDtoCopyWith<$Res> {
  factory _$AdminChurchDtoCopyWith(_AdminChurchDto value, $Res Function(_AdminChurchDto) _then) = __$AdminChurchDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String location, String? description,@JsonKey(name: 'is_verified', defaultValue: false) bool isVerified,@JsonKey(name: 'member_count', defaultValue: 0) int memberCount
});




}
/// @nodoc
class __$AdminChurchDtoCopyWithImpl<$Res>
    implements _$AdminChurchDtoCopyWith<$Res> {
  __$AdminChurchDtoCopyWithImpl(this._self, this._then);

  final _AdminChurchDto _self;
  final $Res Function(_AdminChurchDto) _then;

/// Create a copy of AdminChurchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? location = null,Object? description = freezed,Object? isVerified = null,Object? memberCount = null,}) {
  return _then(_AdminChurchDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
