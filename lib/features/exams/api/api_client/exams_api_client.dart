import 'package:dio/dio.dart';
import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/features/auth/data/models/auth_api_response.dart';
import 'package:exam_app/features/exams/api/api_client/api_keys.dart';
import 'package:exam_app/features/exams/data/models/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/get_all_questions_on_exam_response.dart';
import 'package:exam_app/features/exams/data/models/get_exam_by_id_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';


part 'exams_api_client.g.dart';

@RestApi()
abstract class ExamsApiClient {
  @factoryMethod
  factory ExamsApiClient(Dio dio) = _ExamsApiClient;

  //get exam by id
  //take the id with the endpoint
  @GET(AppEndpoints.getExamById)
  Future<GetExamByIdResponse> getExamByIDApi(
      @Path(ApiKeys.examKey) String examId,
      //@Header(ApiKeys.tokenKey) String token,
      );

  //get all questions on exam
  @GET(AppEndpoints.getAllQuestionsOnExam)
  Future<GetAllQuestionsOnExamResponse> getAllQuestionsOnExamApi(
      @Query(ApiKeys.examKey) String examId,
     // @Header(ApiKeys.tokenKey) String token,
      );

  //check Questions
  @POST(AppEndpoints.checkQuestions)
  Future<CheckQuestionsResponse> checkQuestionsApi(
      @Body() CheckQuestionsRequest request,
     // @Header(ApiKeys.tokenKey) String token,
      );
}