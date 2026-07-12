// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'church_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChurchDto {

@JsonKey(name: 'name') String? get name;@JsonKey(name: 'image_url') String? get imageUrl;
/// Create a copy of ChurchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChurchDtoCopyWith<ChurchDto> get copyWith => _$ChurchDtoCopyWithImpl<ChurchDto>(this as ChurchDto, _$identity);

  /// Serializes this ChurchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChurchDto&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,imageUrl);

@override
String toString() {
  return 'ChurchDto(name: $name, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $ChurchDtoCopyWith<$Res>  {
  factory $ChurchDtoCopyWith(ChurchDto value, $Res Function(ChurchDto) _then) = _$ChurchDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name') String? name,@JsonKey(name: 'image_url') String? imageUrl
});




}
/// @nodoc
class _$ChurchDtoCopyWithImpl<$Res>
    implements $ChurchDtoCopyWith<$Res> {
  _$ChurchDtoCopyWithImpl(this._self, this._then);

  final ChurchDto _self;
  final $Res Function(ChurchDto) _then;

/// Create a copy of ChurchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChurchDto].
extension ChurchDtoPatterns on ChurchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChurchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChurchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChurchDto value)  $default,){
final _that = this;
switch (_that) {
case _ChurchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChurchDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChurchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String? name, @JsonKey(name: 'image_url')  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChurchDto() when $default != null:
return $default(_that.name,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String? name, @JsonKey(name: 'image_url')  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _ChurchDto():
return $default(_that.name,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name')  String? name, @JsonKey(name: 'image_url')  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _ChurchDto() when $default != null:
return $default(_that.name,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChurchDto implements ChurchDto {
  const _ChurchDto({@JsonKey(name: 'name') this.name, @JsonKey(name: 'image_url') this.imageUrl});
  factory _ChurchDto.fromJson(Map<String, dynamic> json) => _$ChurchDtoFromJson(json);

@override@JsonKey(name: 'name') final  String? name;
@override@JsonKey(name: 'image_url') final  String? imageUrl;

/// Create a copy of ChurchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChurchDtoCopyWith<_ChurchDto> get copyWith => __$ChurchDtoCopyWithImpl<_ChurchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChurchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChurchDto&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,imageUrl);

@override
String toString() {
  return 'ChurchDto(name: $name, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$ChurchDtoCopyWith<$Res> implements $ChurchDtoCopyWith<$Res> {
  factory _$ChurchDtoCopyWith(_ChurchDto value, $Res Function(_ChurchDto) _then) = __$ChurchDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name') String? name,@JsonKey(name: 'image_url') String? imageUrl
});




}
/// @nodoc
class __$ChurchDtoCopyWithImpl<$Res>
    implements _$ChurchDtoCopyWith<$Res> {
  __$ChurchDtoCopyWithImpl(this._self, this._then);

  final _ChurchDto _self;
  final $Res Function(_ChurchDto) _then;

/// Create a copy of ChurchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? imageUrl = freezed,}) {
  return _then(_ChurchDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
