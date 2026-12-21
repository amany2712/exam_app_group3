import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/data/models/forget_password_response.dart';
import 'package:exam_app/features/auth/data/models/reset_password_response.dart';
import 'package:exam_app/features/auth/data/models/verify_reset_code_response.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/entities/forget_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/reset_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/verify_reset_code_entity.dart';
import 'package:exam_app/features/auth/domain/repo/auth_repo.dart';
import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/verify_reset_code_request.dart';
import 'package:injectable/injectable.dart';

// @LazySingleton(as: AuthRepo)
@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource _authRemoteDataSource;

  AuthRepoImpl(this._authRemoteDataSource);

  @override
  Future<BaseResponse<AuthEntity>> signUp({
    required SignUpRequest userData,
  }) async {
    final response = await _authRemoteDataSource.signUp(userData);

    switch (response) {
      case SuccessBaseResponse<AuthApiResponse>():
        return SuccessBaseResponse<AuthEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<AuthApiResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<AuthEntity>> signIn({
    required SignInRequest userData,
  }) async {
    final response = await _authRemoteDataSource.signIn(userData);

    switch (response) {
      case SuccessBaseResponse<AuthApiResponse>():
        return SuccessBaseResponse<AuthEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<AuthApiResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<ForgetPasswordEntity>> forgotPassword({required ForgetPasswordRequest request})async {
    final response = await _authRemoteDataSource.forgetPassword(request);

    switch (response) {
      case SuccessBaseResponse<ForgetPasswordResponse>():
        return SuccessBaseResponse<ForgetPasswordEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<ForgetPasswordResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<ResetPasswordEntity>> resetPassword({required ResetPasswordRequest request}) async{
    final response = await _authRemoteDataSource.resetPassword(request);

    switch (response) {
      case SuccessBaseResponse<ResetPasswordResponse>():
        return SuccessBaseResponse<ResetPasswordEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<ResetPasswordResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<VerifyResetCodeEntity>> verifyResetCode({required VerifyResetCodeRequest request}) async {
    final response = await _authRemoteDataSource.verifyResetCode(request);

    switch (response) {
      case SuccessBaseResponse<VerifyResetCodeResponse>():
        return SuccessBaseResponse<VerifyResetCodeEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<VerifyResetCodeResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }
}
