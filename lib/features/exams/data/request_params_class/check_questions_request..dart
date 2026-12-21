import 'question_answer_request.dart';

class CheckQuestionsRequest {
  final List<QuestionAnswerRequest> answers;
  final int time;

  CheckQuestionsRequest({
    required this.answers,
    required this.time,
  });
}