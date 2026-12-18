import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/utils/safe_call.dart';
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

@Injectable(as: AuthRemoteDataSource)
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

  // ================= FORGET PASSWORD =================

  @override
  Future<BaseResponse<ForgetPasswordResponse>> forgetPassword(
    ForgetPasswordRequest passwordRequest,
  )
 async {
    //TODO: Uncomment this line when backend is ready
    // return safeCall(() => _apiClient.forgetPassword(passwordRequest));

    return safeCall(() async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return ForgetPasswordResponse(
      message: AppStrings.resetcodeSuccess,
    );
  });
  }


  // ================= RESET PASSWORD =================

  @override
  Future<BaseResponse<AuthApiResponse>> signUp(SignUpRequest user) {
    return safeApiCall(() => _apiClient.signUP(user));
  Future<BaseResponse<ResetPasswordResponse>> resetPassword(
    ResetPasswordRequest resetPasswordRequest,
  )
  async {
    //TODO: Uncomment this line when backend is ready
    // return safeCall(() => _apiClient.resetPassword(resetPasswordRequest));

    return safeCall(() async {
      await Future.delayed(
        const Duration(seconds: 1),
      );

      return ResetPasswordResponse(
        message: AppStrings.resetPasswordSuccess,
      );
    });


  }

  // ================= VERIFY RESET CODE =================

  @override
  Future<BaseResponse<AuthApiResponse>> signIn(SignInRequest user) {
    return safeApiCall(() => _apiClient.signIn(user));

@override
Future<BaseResponse<VerifyResetCodeResponse>> verifyResetCode(
  VerifyResetCodeRequest verifyCodeRequest,
) async {
  //TODO: Uncomment this line when backend is ready
  // return safeCall(
  //   () => _apiClient.verifyResetCode(verifyCodeRequest),
  // );

  // TEMPORARY MOCK RESPONSE

  await Future.delayed(
    const Duration(seconds: 1),
  );

  if (verifyCodeRequest.resetCode != '1234') {
    return ErrorBaseResponse.fromErrorMsg(
      AppStrings.codeInvalidError,
    );
  }

  return safeCall(() async {
    return VerifyResetCodeResponse(
      message: AppStrings.codeVerifiedSuccess,
    );
  });



}

}