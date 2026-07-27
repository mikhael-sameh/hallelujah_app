// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asset_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetDto {

 int get id;@JsonKey(name: 'asset_type') String get assetType;@JsonKey(name: 'original_filename') String get originalFilename; double? get duration;@JsonKey(name: 'file_size') int get fileSize;
/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssetDtoCopyWith<AssetDto> get copyWith => _$AssetDtoCopyWithImpl<AssetDto>(this as AssetDto, _$identity);

  /// Serializes this AssetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.assetType, assetType) || other.assetType == assetType)&&(identical(other.originalFilename, originalFilename) || other.originalFilename == originalFilename)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,assetType,originalFilename,duration,fileSize);

@override
String toString() {
  return 'AssetDto(id: $id, assetType: $assetType, originalFilename: $originalFilename, duration: $duration, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class $AssetDtoCopyWith<$Res>  {
  factory $AssetDtoCopyWith(AssetDto value, $Res Function(AssetDto) _then) = _$AssetDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'asset_type') String assetType,@JsonKey(name: 'original_filename') String originalFilename, double? duration,@JsonKey(name: 'file_size') int fileSize
});




}
/// @nodoc
class _$AssetDtoCopyWithImpl<$Res>
    implements $AssetDtoCopyWith<$Res> {
  _$AssetDtoCopyWithImpl(this._self, this._then);

  final AssetDto _self;
  final $Res Function(AssetDto) _then;

/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assetType = null,Object? originalFilename = null,Object? duration = freezed,Object? fileSize = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AssetDto].
extension AssetDtoPatterns on AssetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssetDto value)  $default,){
final _that = this;
switch (_that) {
case _AssetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssetDto value)?  $default,){
final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'asset_type')  String assetType, @JsonKey(name: 'original_filename')  String originalFilename,  double? duration, @JsonKey(name: 'file_size')  int fileSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
return $default(_that.id,_that.assetType,_that.originalFilename,_that.duration,_that.fileSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'asset_type')  String assetType, @JsonKey(name: 'original_filename')  String originalFilename,  double? duration, @JsonKey(name: 'file_size')  int fileSize)  $default,) {final _that = this;
switch (_that) {
case _AssetDto():
return $default(_that.id,_that.assetType,_that.originalFilename,_that.duration,_that.fileSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'asset_type')  String assetType, @JsonKey(name: 'original_filename')  String originalFilename,  double? duration, @JsonKey(name: 'file_size')  int fileSize)?  $default,) {final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
return $default(_that.id,_that.assetType,_that.originalFilename,_that.duration,_that.fileSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssetDto implements AssetDto {
  const _AssetDto({required this.id, @JsonKey(name: 'asset_type') required this.assetType, @JsonKey(name: 'original_filename') required this.originalFilename, this.duration, @JsonKey(name: 'file_size') required this.fileSize});
  factory _AssetDto.fromJson(Map<String, dynamic> json) => _$AssetDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'asset_type') final  String assetType;
@override@JsonKey(name: 'original_filename') final  String originalFilename;
@override final  double? duration;
@override@JsonKey(name: 'file_size') final  int fileSize;

/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssetDtoCopyWith<_AssetDto> get copyWith => __$AssetDtoCopyWithImpl<_AssetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.assetType, assetType) || other.assetType == assetType)&&(identical(other.originalFilename, originalFilename) || other.originalFilename == originalFilename)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,assetType,originalFilename,duration,fileSize);

@override
String toString() {
  return 'AssetDto(id: $id, assetType: $assetType, originalFilename: $originalFilename, duration: $duration, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class _$AssetDtoCopyWith<$Res> implements $AssetDtoCopyWith<$Res> {
  factory _$AssetDtoCopyWith(_AssetDto value, $Res Function(_AssetDto) _then) = __$AssetDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'asset_type') String assetType,@JsonKey(name: 'original_filename') String originalFilename, double? duration,@JsonKey(name: 'file_size') int fileSize
});




}
/// @nodoc
class __$AssetDtoCopyWithImpl<$Res>
    implements _$AssetDtoCopyWith<$Res> {
  __$AssetDtoCopyWithImpl(this._self, this._then);

  final _AssetDto _self;
  final $Res Function(_AssetDto) _then;

/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assetType = null,Object? originalFilename = null,Object? duration = freezed,Object? fileSize = null,}) {
  return _then(_AssetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AssetUrlDto {

 String get url;@JsonKey(name: 'mime_type') String get mimeType;@JsonKey(name: 'file_size') int get fileSize;
/// Create a copy of AssetUrlDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssetUrlDtoCopyWith<AssetUrlDto> get copyWith => _$AssetUrlDtoCopyWithImpl<AssetUrlDto>(this as AssetUrlDto, _$identity);

  /// Serializes this AssetUrlDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssetUrlDto&&(identical(other.url, url) || other.url == url)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,mimeType,fileSize);

@override
String toString() {
  return 'AssetUrlDto(url: $url, mimeType: $mimeType, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class $AssetUrlDtoCopyWith<$Res>  {
  factory $AssetUrlDtoCopyWith(AssetUrlDto value, $Res Function(AssetUrlDto) _then) = _$AssetUrlDtoCopyWithImpl;
@useResult
$Res call({
 String url,@JsonKey(name: 'mime_type') String mimeType,@JsonKey(name: 'file_size') int fileSize
});




}
/// @nodoc
class _$AssetUrlDtoCopyWithImpl<$Res>
    implements $AssetUrlDtoCopyWith<$Res> {
  _$AssetUrlDtoCopyWithImpl(this._self, this._then);

  final AssetUrlDto _self;
  final $Res Function(AssetUrlDto) _then;

/// Create a copy of AssetUrlDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? mimeType = null,Object? fileSize = null,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AssetUrlDto].
extension AssetUrlDtoPatterns on AssetUrlDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssetUrlDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssetUrlDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssetUrlDto value)  $default,){
final _that = this;
switch (_that) {
case _AssetUrlDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssetUrlDto value)?  $default,){
final _that = this;
switch (_that) {
case _AssetUrlDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'file_size')  int fileSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssetUrlDto() when $default != null:
return $default(_that.url,_that.mimeType,_that.fileSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'file_size')  int fileSize)  $default,) {final _that = this;
switch (_that) {
case _AssetUrlDto():
return $default(_that.url,_that.mimeType,_that.fileSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'file_size')  int fileSize)?  $default,) {final _that = this;
switch (_that) {
case _AssetUrlDto() when $default != null:
return $default(_that.url,_that.mimeType,_that.fileSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssetUrlDto implements AssetUrlDto {
  const _AssetUrlDto({required this.url, @JsonKey(name: 'mime_type') required this.mimeType, @JsonKey(name: 'file_size') required this.fileSize});
  factory _AssetUrlDto.fromJson(Map<String, dynamic> json) => _$AssetUrlDtoFromJson(json);

@override final  String url;
@override@JsonKey(name: 'mime_type') final  String mimeType;
@override@JsonKey(name: 'file_size') final  int fileSize;

/// Create a copy of AssetUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssetUrlDtoCopyWith<_AssetUrlDto> get copyWith => __$AssetUrlDtoCopyWithImpl<_AssetUrlDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssetUrlDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssetUrlDto&&(identical(other.url, url) || other.url == url)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,mimeType,fileSize);

@override
String toString() {
  return 'AssetUrlDto(url: $url, mimeType: $mimeType, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class _$AssetUrlDtoCopyWith<$Res> implements $AssetUrlDtoCopyWith<$Res> {
  factory _$AssetUrlDtoCopyWith(_AssetUrlDto value, $Res Function(_AssetUrlDto) _then) = __$AssetUrlDtoCopyWithImpl;
@override @useResult
$Res call({
 String url,@JsonKey(name: 'mime_type') String mimeType,@JsonKey(name: 'file_size') int fileSize
});




}
/// @nodoc
class __$AssetUrlDtoCopyWithImpl<$Res>
    implements _$AssetUrlDtoCopyWith<$Res> {
  __$AssetUrlDtoCopyWithImpl(this._self, this._then);

  final _AssetUrlDto _self;
  final $Res Function(_AssetUrlDto) _then;

/// Create a copy of AssetUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? mimeType = null,Object? fileSize = null,}) {
  return _then(_AssetUrlDto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
