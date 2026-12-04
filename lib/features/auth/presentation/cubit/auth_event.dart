import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/verify_reset_code_request.dart';

sealed class AuthEvent {}

class SignUpEvent extends AuthEvent {
  final SignUpRequest userData;
  SignUpEvent(this.userData);
}

class SignInEvent extends AuthEvent {
  final String email;
  final String password;
  SignInEvent(this.email, this.password);
}

class ForgotPasswordEvent extends AuthEvent {
  final ForgetPasswordRequest request;

  ForgotPasswordEvent(this.request);
}

class VerifyResetCodeEvent extends AuthEvent {
  final VerifyResetCodeRequest request;

  VerifyResetCodeEvent(this.request);
}

class ResetPasswordEvent extends AuthEvent {
  final ResetPasswordRequest request;

  ResetPasswordEvent(this.request);
}