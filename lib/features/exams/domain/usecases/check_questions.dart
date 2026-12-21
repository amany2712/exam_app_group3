import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';
import 'package:exam_app/features/exams/data/request_params_class/request_params.dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckQuestions {
  final ExamRepo _repo;

  CheckQuestions({required this._repo});

  Future<BaseResponse<CheckQuestionsEntity>> checkQuestionsCall(ExamRequestParams <CheckQuestionsRequest> params)async{
    return _repo.checkQuestions(params: params);
  }
}