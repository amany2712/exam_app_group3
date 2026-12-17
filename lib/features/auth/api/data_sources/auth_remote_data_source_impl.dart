import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/api/api_client/api_client.dart';
import 'package:exam_app/features/auth/api/data_sources/safe_api_call.dart';
import 'package:exam_app/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiClient _apiClient;
  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<AuthApiResponse>> signUp(SignUpRequest user) {
    return safeApiCall(() => _apiClient.signUP(user));
  }

  @override
  Future<BaseResponse<AuthApiResponse>> signIn(SignInRequest user) {
    return safeApiCall(() => _apiClient.signIn(user));
  }
}