import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/core/utils/safe_call.dart';
import 'package:exam_app/features/home/subjects/api/api_client/home_api_client.dart';
import 'package:exam_app/features/home/subjects/data/data_sources/remote_data_source.dart';
import 'package:exam_app/features/home/subjects/data/models/exam_details_response.dart';
import 'package:exam_app/features/home/subjects/data/models/exams_response.dart';
import 'package:exam_app/features/home/subjects/data/models/subjects_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: RemoteDataSource)
class RemoteDataSourceImpl implements RemoteDataSource {

  HomeApiClient _homeApiClient;

  RemoteDataSourceImpl({required this._homeApiClient});

  
  @override
  Future<BaseResponse<SubjectsResponse>> getAllSubjects() async {
   return safeCall(
    () => _homeApiClient.getAllSubjects()
    );
  }

  @override
  Future<BaseResponse<ExamsResponse>> getAllExams( String subjectId,) async {
    return safeCall(
      () => _homeApiClient.getAllExams( subjectId )
      );
  }

  @override
  Future<BaseResponse<ExamDetailsResponse>> getExamDetails(String examId) {
    return safeCall(
      () => _homeApiClient.getExamDetails(examId)
      );
  }

}