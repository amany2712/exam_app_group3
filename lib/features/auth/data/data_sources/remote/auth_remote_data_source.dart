import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';

//contract or repo

abstract interface class AuthRemoteDataSource {
  Future<BaseResponse<AuthApiResponse>> signUp(SignUpRequest user);
  Future<BaseResponse<AuthApiResponse>> signIn(SignInRequest user);
}
