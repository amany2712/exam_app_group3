import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';



part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required BaseState<AuthEntity> authState,
  }) = _AuthState;
  factory AuthState.initial() => AuthState(
    authState: BaseState<AuthEntity>(
      isLoading: false,
      errMsg: null,
      data: null,
    ),
  );
}
import 'package:exam_app/features/auth/domain/entities/forget_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/verify_reset_code_entity.dart';
import 'package:exam_app/features/auth/domain/entities/reset_password_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(BaseState<AuthEntity>())
    BaseState<AuthEntity> authState,

    @Default(BaseState<ForgetPasswordEntity>())
    BaseState<ForgetPasswordEntity> forgotPasswordState,

    @Default(BaseState<VerifyResetCodeEntity>())
    BaseState<VerifyResetCodeEntity> verifyResetCodeState,

    @Default(BaseState<ResetPasswordEntity>())
    BaseState<ResetPasswordEntity> resetPasswordState,
  }) = _AuthState;
}


