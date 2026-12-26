import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';

abstract interface class ExamRepo {
  Future<BaseResponse<GetExamByIdEntity>> getExamByID({
    required String examId,
  });
  Future<BaseResponse<GetAllQuestionsOnExamEntity>> getAllQuestionsOnExam({
    required String examId,
  });
  Future<BaseResponse<CheckQuestionsEntity>> checkQuestions({
    required CheckQuestionsRequest params,
  });
}
