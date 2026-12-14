import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/api/api_client/api_client.dart';
import 'package:exam_app/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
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
}