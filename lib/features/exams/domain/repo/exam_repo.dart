import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';
import 'package:exam_app/features/exams/data/request_params_class/request_params.dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';

abstract class ExamRepo {
  Future<BaseResponse<GetExamByIdEntity>> getExamByID({
    required ExamRequestParams<String> params,
  });
  Future<BaseResponse<GetAllQuestionsOnExamEntity>> getAllQuestionsOnExamBy({
    required ExamRequestParams <String> params,
  });
  Future<BaseResponse<CheckQuestionsEntity>> checkQuestions({
    required ExamRequestParams <CheckQuestionsRequest> params,
  });
}
