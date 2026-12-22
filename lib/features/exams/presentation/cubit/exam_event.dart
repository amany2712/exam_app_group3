import 'package:exam_app/features/exams/data/request_params_class/check_questions_request..dart';

sealed class ExamEvent {}

class GetExamByIdEvent extends ExamEvent{
  final String examId;
  GetExamByIdEvent(this.examId);
}
class GetAllQuestionsEvent extends ExamEvent{
  final String examId;
  GetAllQuestionsEvent(this.examId);
}
class CheckQuestionsEvent extends ExamEvent{
  final CheckQuestionsRequest params;
  CheckQuestionsEvent(this.params);
}
