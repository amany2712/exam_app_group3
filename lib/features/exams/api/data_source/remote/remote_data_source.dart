//contract or repo

import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/models/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/get_all_questions_on_exam_response.dart';
import 'package:exam_app/features/exams/data/models/get_exam_by_id_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/request_params.dart';

abstract interface class ExamRemoteDataSource {
  //take exam id and token
  Future<BaseResponse<GetExamByIdResponse>> getExamByID(ExamRequestParams<String> params);

  //take exam id and token
  Future<BaseResponse<GetAllQuestionsOnExamResponse>> getAllQuestionsOnExamBy(ExamRequestParams<String> params);

  //take list of questions and answers an token
  Future<BaseResponse<CheckQuestionsResponse>> checkQuestions(ExamRequestParams params);

}