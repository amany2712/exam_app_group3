import 'package:dio/dio.dart';
import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/features/home/subjects/data/models/exam_details_response.dart';
import 'package:exam_app/features/home/subjects/data/models/exams_response.dart';
import 'package:exam_app/features/home/subjects/data/models/subjects_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'home_api_client.g.dart';

@injectable
@RestApi()
abstract class HomeApiClient {
  @factoryMethod
  factory HomeApiClient(Dio dio) = _HomeApiClient;

  @GET(AppEndpoints.getAllSubjects)
  Future<SubjectsResponse> getAllSubjects();

 @GET(AppEndpoints.getAllExams)
 Future<ExamsResponse> getAllExams(
  @Query(AppStrings.subjectQuery) String subjectId,
 );

 @GET(AppEndpoints.getExamDetails)
Future<ExamDetailsResponse> getExamDetails(
  @Path(AppStrings.examId) String examId,
);
}


