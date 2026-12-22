import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/data_source/remote/exam_remote_data_source.dart';
import 'package:exam_app/features/exams/data/models/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/get_all_questions_on_exam_response.dart';
import 'package:exam_app/features/exams/data/models/get_exam_by_id_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';
import 'package:exam_app/features/exams/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamRemoteDataSource _examRemoteDataSource;

  ExamRepoImpl({required this._examRemoteDataSource});

  @override
  Future<BaseResponse<GetExamByIdEntity>> getExamByID({
    required String examId,
  }) async {
    final response = await _examRemoteDataSource.getExamByID(examId);

    switch (response) {
      case SuccessBaseResponse<GetExamByIdResponse>():
        return SuccessBaseResponse<GetExamByIdEntity>(
          data: response.data.toEntity(),
        );
      case ErrorBaseResponse<GetExamByIdResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<GetAllQuestionsOnExamEntity>> getAllQuestionsOnExam({
    required String examId,
  }) async {
    final response = await _examRemoteDataSource.getAllQuestionsOnExam(
      examId,
    );
    switch (response) {
      case SuccessBaseResponse<GetAllQuestionsOnExamResponse>():
        return SuccessBaseResponse<GetAllQuestionsOnExamEntity>(
          data: response.data.toEntity(),
        );
      case ErrorBaseResponse<GetAllQuestionsOnExamResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<CheckQuestionsEntity>> checkQuestions({
    required CheckQuestionsRequest params,
  }) async {
    final response = await _examRemoteDataSource.checkQuestions(
      params,
    );
    switch (response) {
      case SuccessBaseResponse<CheckQuestionsResponse>():
        return SuccessBaseResponse<CheckQuestionsEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<CheckQuestionsResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }



}
