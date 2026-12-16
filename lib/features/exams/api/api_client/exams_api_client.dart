import 'package:dio/dio.dart';
import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';


part 'exams_api_client.g.dart';

@RestApi()
abstract class ExamsApiClient {
  @factoryMethod
  factory ExamsApiClient(Dio dio) = _ExamsApiClient;

  @POST(AppEndpoints.signUp)
  Future<AuthApiResponse> signUP();

  //get exam by id
  @GET(AppEndpoints.getExamById)
  Future<>getExamById()

}