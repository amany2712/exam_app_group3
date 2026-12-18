import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';

sealed class AuthEvent {}

class SignUpEvent extends AuthEvent {
  final SignUpRequest userData;
  SignUpEvent(this.userData);
}

class SignInEvent extends AuthEvent {
  final SignInRequest userData;
  final bool rememberMe;
  SignInEvent(this.userData, {this.rememberMe = false});
}

class ForgetPasswordEvent extends AuthEvent {
  final ForgetPasswordRequest request;

  ForgetPasswordEvent(this.request);
}

class VerifyResetCodeEvent extends AuthEvent {
  final VerifyResetCodeRequest request;

  VerifyResetCodeEvent(this.request);
}

class ResetPasswordEvent extends AuthEvent {
  final ResetPasswordRequest request;

  ResetPasswordEvent(this.request);
  final SignInRequest userData;
  final bool rememberMe;
  SignInEvent(this.userData, {this.rememberMe = false});
}