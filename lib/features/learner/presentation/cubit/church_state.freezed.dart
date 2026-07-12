// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'church_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChurchState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChurchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChurchState()';
}


}

/// @nodoc
class $ChurchStateCopyWith<$Res>  {
$ChurchStateCopyWith(ChurchState _, $Res Function(ChurchState) __);
}


/// Adds pattern-matching-related methods to [ChurchState].
extension ChurchStatePatterns on ChurchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,TResult Function( _JoinedSuccess value)?  joinedSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _JoinedSuccess() when joinedSuccess != null:
return joinedSuccess(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,required TResult Function( _JoinedSuccess value)  joinedSuccess,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);case _JoinedSuccess():
return joinedSuccess(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,TResult? Function( _JoinedSuccess value)?  joinedSuccess,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _JoinedSuccess() when joinedSuccess != null:
return joinedSuccess(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ChurchEntity church)?  loaded,TResult Function( Failure failure)?  error,TResult Function( ChurchEntity church)?  joinedSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.church);case _Error() when error != null:
return error(_that.failure);case _JoinedSuccess() when joinedSuccess != null:
return joinedSuccess(_that.church);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ChurchEntity church)  loaded,required TResult Function( Failure failure)  error,required TResult Function( ChurchEntity church)  joinedSuccess,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.church);case _Error():
return error(_that.failure);case _JoinedSuccess():
return joinedSuccess(_that.church);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ChurchEntity church)?  loaded,TResult? Function( Failure failure)?  error,TResult? Function( ChurchEntity church)?  joinedSuccess,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.church);case _Error() when error != null:
return error(_that.failure);case _JoinedSuccess() when joinedSuccess != null:
return joinedSuccess(_that.church);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ChurchState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChurchState.initial()';
}


}




/// @nodoc


class _Loading implements ChurchState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChurchState.loading()';
}


}




/// @nodoc


class _Loaded implements ChurchState {
  const _Loaded(this.church);
  

 final  ChurchEntity church;

/// Create a copy of ChurchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.church, church) || other.church == church));
}


@override
int get hashCode => Object.hash(runtimeType,church);

@override
String toString() {
  return 'ChurchState.loaded(church: $church)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $ChurchStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 ChurchEntity church
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of ChurchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? church = null,}) {
  return _then(_Loaded(
null == church ? _self.church : church // ignore: cast_nullable_to_non_nullable
as ChurchEntity,
  ));
}


}

/// @nodoc


class _Error implements ChurchState {
  const _Error(this.failure);
  

 final  Failure failure;

/// Create a copy of ChurchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'ChurchState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ChurchStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of ChurchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_Error(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc


class _JoinedSuccess implements ChurchState {
  const _JoinedSuccess(this.church);
  

 final  ChurchEntity church;

/// Create a copy of ChurchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinedSuccessCopyWith<_JoinedSuccess> get copyWith => __$JoinedSuccessCopyWithImpl<_JoinedSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinedSuccess&&(identical(other.church, church) || other.church == church));
}


@override
int get hashCode => Object.hash(runtimeType,church);

@override
String toString() {
  return 'ChurchState.joinedSuccess(church: $church)';
}


}

/// @nodoc
abstract mixin class _$JoinedSuccessCopyWith<$Res> implements $ChurchStateCopyWith<$Res> {
  factory _$JoinedSuccessCopyWith(_JoinedSuccess value, $Res Function(_JoinedSuccess) _then) = __$JoinedSuccessCopyWithImpl;
@useResult
$Res call({
 ChurchEntity church
});




}
/// @nodoc
class __$JoinedSuccessCopyWithImpl<$Res>
    implements _$JoinedSuccessCopyWith<$Res> {
  __$JoinedSuccessCopyWithImpl(this._self, this._then);

  final _JoinedSuccess _self;
  final $Res Function(_JoinedSuccess) _then;

/// Create a copy of ChurchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? church = null,}) {
  return _then(_JoinedSuccess(
null == church ? _self.church : church // ignore: cast_nullable_to_non_nullable
as ChurchEntity,
  ));
}


}

// dart format on
