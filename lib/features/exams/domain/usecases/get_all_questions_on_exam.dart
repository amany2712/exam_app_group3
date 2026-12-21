import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/request_params.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllQuestionsOnExam {
  ExamRepo _repo;

  GetAllQuestionsOnExam({required this._repo});

  Future<BaseResponse<GetAllQuestionsOnExamEntity>> getAllQuestionsOnExamCall(ExamRequestParams <String> params) async{
    return _repo.getAllQuestionsOnExam(params: params);
  }

}