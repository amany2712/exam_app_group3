// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {

 BaseState<AuthEntity> get authState; BaseState<ForgetPasswordEntity> get forgotPasswordState; BaseState<VerifyResetCodeEntity> get verifyResetCodeState; BaseState<ResetPasswordEntity> get resetPasswordState;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.authState, _this.authState) || other.authState == _this.authState)&&(identical(other.forgotPasswordState, _this.forgotPasswordState) || other.forgotPasswordState == _this.forgotPasswordState)&&(identical(other.verifyResetCodeState, _this.verifyResetCodeState) || other.verifyResetCodeState == _this.verifyResetCodeState)&&(identical(other.resetPasswordState, _this.resetPasswordState) || other.resetPasswordState == _this.resetPasswordState));
}


@override
int get hashCode {
  final _this = this as AuthState;
  return Object.hash(runtimeType,_this.authState,_this.forgotPasswordState,_this.verifyResetCodeState,_this.resetPasswordState);
}

@override
String toString() {
  final _this = this as AuthState;
  return 'AuthState(authState: ${_this.authState}, forgotPasswordState: ${_this.forgotPasswordState}, verifyResetCodeState: ${_this.verifyResetCodeState}, resetPasswordState: ${_this.resetPasswordState})';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 BaseState<AuthEntity> authState, BaseState<ForgetPasswordEntity> forgotPasswordState, BaseState<VerifyResetCodeEntity> verifyResetCodeState, BaseState<ResetPasswordEntity> resetPasswordState
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authState = null,Object? forgotPasswordState = null,Object? verifyResetCodeState = null,Object? resetPasswordState = null,}) {
  return _then(AuthState(
authState: null == authState ? _self.authState : authState // ignore: cast_nullable_to_non_nullable
as BaseState<AuthEntity>,forgotPasswordState: null == forgotPasswordState ? _self.forgotPasswordState : forgotPasswordState // ignore: cast_nullable_to_non_nullable
as BaseState<ForgetPasswordEntity>,verifyResetCodeState: null == verifyResetCodeState ? _self.verifyResetCodeState : verifyResetCodeState // ignore: cast_nullable_to_non_nullable
as BaseState<VerifyResetCodeEntity>,resetPasswordState: null == resetPasswordState ? _self.resetPasswordState : resetPasswordState // ignore: cast_nullable_to_non_nullable
as BaseState<ResetPasswordEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<AuthEntity> authState,  BaseState<ForgetPasswordEntity> forgotPasswordState,  BaseState<VerifyResetCodeEntity> verifyResetCodeState,  BaseState<ResetPasswordEntity> resetPasswordState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.authState,_that.forgotPasswordState,_that.verifyResetCodeState,_that.resetPasswordState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<AuthEntity> authState,  BaseState<ForgetPasswordEntity> forgotPasswordState,  BaseState<VerifyResetCodeEntity> verifyResetCodeState,  BaseState<ResetPasswordEntity> resetPasswordState)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.authState,_that.forgotPasswordState,_that.verifyResetCodeState,_that.resetPasswordState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<AuthEntity> authState,  BaseState<ForgetPasswordEntity> forgotPasswordState,  BaseState<VerifyResetCodeEntity> verifyResetCodeState,  BaseState<ResetPasswordEntity> resetPasswordState)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.authState,_that.forgotPasswordState,_that.verifyResetCodeState,_that.resetPasswordState);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
  const _AuthState({this.authState = const BaseState<AuthEntity>(), this.forgotPasswordState = const BaseState<ForgetPasswordEntity>(), this.verifyResetCodeState = const BaseState<VerifyResetCodeEntity>(), this.resetPasswordState = const BaseState<ResetPasswordEntity>()});
  

@override@JsonKey() final  BaseState<AuthEntity> authState;
@override@JsonKey() final  BaseState<ForgetPasswordEntity> forgotPasswordState;
@override@JsonKey() final  BaseState<VerifyResetCodeEntity> verifyResetCodeState;
@override@JsonKey() final  BaseState<ResetPasswordEntity> resetPasswordState;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.authState, authState) || other.authState == authState)&&(identical(other.forgotPasswordState, forgotPasswordState) || other.forgotPasswordState == forgotPasswordState)&&(identical(other.verifyResetCodeState, verifyResetCodeState) || other.verifyResetCodeState == verifyResetCodeState)&&(identical(other.resetPasswordState, resetPasswordState) || other.resetPasswordState == resetPasswordState));
}


@override
int get hashCode {
    return Object.hash(runtimeType,authState,forgotPasswordState,verifyResetCodeState,resetPasswordState);
}

@override
String toString() {
    return 'AuthState(authState: $authState, forgotPasswordState: $forgotPasswordState, verifyResetCodeState: $verifyResetCodeState, resetPasswordState: $resetPasswordState)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<AuthEntity> authState, BaseState<ForgetPasswordEntity> forgotPasswordState, BaseState<VerifyResetCodeEntity> verifyResetCodeState, BaseState<ResetPasswordEntity> resetPasswordState
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authState = null,Object? forgotPasswordState = null,Object? verifyResetCodeState = null,Object? resetPasswordState = null,}) {
  return _then(_AuthState(
authState: null == authState ? _self.authState : authState // ignore: cast_nullable_to_non_nullable
as BaseState<AuthEntity>,forgotPasswordState: null == forgotPasswordState ? _self.forgotPasswordState : forgotPasswordState // ignore: cast_nullable_to_non_nullable
as BaseState<ForgetPasswordEntity>,verifyResetCodeState: null == verifyResetCodeState ? _self.verifyResetCodeState : verifyResetCodeState // ignore: cast_nullable_to_non_nullable
as BaseState<VerifyResetCodeEntity>,resetPasswordState: null == resetPasswordState ? _self.resetPasswordState : resetPasswordState // ignore: cast_nullable_to_non_nullable
as BaseState<ResetPasswordEntity>,
  ));
}


}

// dart format on
