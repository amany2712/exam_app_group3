import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/core/utils/safe_call.dart';
import 'package:exam_app/features/exams/api/api_client/exams_api_client.dart';
import 'package:exam_app/features/exams/data/data_source/remote/exam_remote_data_source.dart';
import 'package:exam_app/features/exams/data/models/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/get_all_questions_on_exam_response.dart';
import 'package:exam_app/features/exams/data/models/get_exam_by_id_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';
import 'package:exam_app/features/exams/data/request_params_class/request_params.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRemoteDataSource)
class ExamRemoteDataSourceImpl implements ExamRemoteDataSource{
  final ExamsApiClient _apiClient;

  ExamRemoteDataSourceImpl({required this._apiClient});


  @override
  Future<BaseResponse<GetExamByIdResponse>> getExamByID(String examId) {
    return safeCall(() => _apiClient.getExamByIDApi(examId));
  }

  @override
  Future<BaseResponse<GetAllQuestionsOnExamResponse>> getAllQuestionsOnExam(String examId) {
    return safeCall(() => _apiClient.getAllQuestionsOnExamApi(examId));
  }

  @override
  Future<BaseResponse<CheckQuestionsResponse>> checkQuestions(CheckQuestionsRequest params) {
    return safeCall(() => _apiClient.checkQuestionsApi(params));
  }



}