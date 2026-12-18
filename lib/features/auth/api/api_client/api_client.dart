import 'package:dio/dio.dart';
import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/auth/data/models/change_password_response.dart';
import 'package:exam_app/features/auth/data/models/logout_response.dart';
import 'package:injectable/injectable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';
@lazySingleton
@RestApi()
abstract class AuthApiClient {
  @factoryMethod
  factory AuthApiClient(Dio dio) = _AuthApiClient;

  @POST(AppEndpoints.signUp)
  Future<AuthApiResponse> signUP(@Body() SignUpRequest request);

   @POST(AppEndpoints.signIn)
  Future<AuthApiResponse> signIn(@Body() SignInRequest request);

   @PATCH(AppEndpoints.changePassword)
  Future<ChangePasswordResponse> changePassword();

  @GET(AppEndpoints.logout)
  Future<LogoutResponse> logout();

  // Forget Password
  @POST(AppEndpoints.forgetPassword)
  Future<ForgetPasswordResponse> forgetPassword(
    @Body() ForgetPasswordRequest request,
  );

   // Verify Reset Code
  @POST(AppEndpoints.verifyResetCode)
  Future<VerifyResetCodeResponse> verifyResetCode(
    @Body() VerifyResetCodeRequest request,
  );

   // Reset Password
  @POST(AppEndpoints.resetPassword)
  Future<ResetPasswordResponse> resetPassword(
    @Body() ResetPasswordRequest request,
  );



}