import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/api/api_client/api_client.dart';
import 'package:exam_app/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/data/models/forget_password_response.dart';
import 'package:exam_app/features/auth/data/models/reset_password_response.dart';
import 'package:exam_app/features/auth/data/models/verify_reset_code_response.dart';
import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/verify_reset_code_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiClient _apiClient;
  AuthRemoteDataSourceImpl(this._apiClient);

  //ApiClient
  @override
  Future<BaseResponse<AuthApiResponse>> signUp(SignUpRequest user) async {
    try {
      final AuthApiResponse response = await _apiClient.signUP(user);
      return SuccessBaseResponse(data: response);
    } catch (e) {
      return ErrorBaseResponse<AuthApiResponse>(
        errorObj: e,
      );
    }
  }

  @override
  Future<BaseResponse<AuthApiResponse>> signIn(SignInRequest user) async {
    try {
      final AuthApiResponse response = await _apiClient.signIn(user);
      return SuccessBaseResponse(data: response);
    } catch (e) {
      return ErrorBaseResponse<AuthApiResponse>(
        errorObj: e,
      );
    }
  }

  @override
  Future<BaseResponse<ForgetPasswordResponse>> forgetPassword(ForgetPasswordRequest passwordRequest) async {
    try {
      final ForgetPasswordResponse response = await _apiClient.forgetPassword(passwordRequest);
      return SuccessBaseResponse(data: response);
    } catch (e) {
      return ErrorBaseResponse<ForgetPasswordResponse>(
        errorObj: e,
      );
    }
  }

  @override
  Future<BaseResponse<ResetPasswordResponse>> resetPassword(ResetPasswordRequest resetPasswordRequest) async {
    try {
      final ResetPasswordResponse response = await _apiClient.resetPassword(resetPasswordRequest);
      return SuccessBaseResponse(data: response);
    } catch (e) {
      return ErrorBaseResponse<ResetPasswordResponse>(
        errorObj: e,
      );
    }
  }

  @override
  Future<BaseResponse<VerifyResetCodeResponse>> verifyResetCode(VerifyResetCodeRequest verifyCodeRequest) async {
    try {
      final VerifyResetCodeResponse response = await _apiClient.verifyResetCode(verifyCodeRequest);
      return SuccessBaseResponse(data: response);
    } catch (e) {
      return ErrorBaseResponse<VerifyResetCodeResponse>(
        errorObj: e,
      );
    }
  }
}