import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';


sealed class AuthEvent {}

class SignUpEvent extends AuthEvent {
  final SignUpRequest userData;
  SignUpEvent(this.userData);
}

class SignInEvent extends AuthEvent {
  final SignInRequest userData;
  SignInEvent(this.userData);
}