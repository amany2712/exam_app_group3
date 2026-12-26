import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllQuestionsOnExamUseCase {
  ExamRepo _repo;
  GetAllQuestionsOnExamUseCase({required this._repo});

  int _currentQuestionNumber = 0;
  int get currentQuestionNumberGetter => _currentQuestionNumber;
  set currentQuestionNumberSetter (int num){
    _currentQuestionNumber = num;
  }

  Future<BaseResponse<GetAllQuestionsOnExamEntity>> getAllQuestionsOnExamCall(String examId) async{
    return _repo.getAllQuestionsOnExam(examId: examId);
  }

}