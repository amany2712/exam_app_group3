import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/data/models/forget_password_response.dart';
import 'package:exam_app/features/auth/data/models/reset_password_response.dart';
import 'package:exam_app/features/auth/data/models/verify_reset_code_response.dart';
import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/verify_reset_code_request.dart';

//contract or repo

abstract interface class AuthRemoteDataSource {
  Future<BaseResponse<AuthApiResponse>> signUp(SignUpRequest user);
  Future<BaseResponse<AuthApiResponse>> signIn(SignInRequest user);

  Future<BaseResponse<ForgetPasswordResponse>> forgetPassword(
    ForgetPasswordRequest passwordRequest
    );

    Future<BaseResponse<ResetPasswordResponse>> resetPassword(
    ResetPasswordRequest resetPasswordRequest
    );

    Future<BaseResponse<VerifyResetCodeResponse>> verifyResetCode(
    VerifyResetCodeRequest verifyCodeRequest
    );
}
