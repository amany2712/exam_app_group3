class CheckQuestionsRequest {
  final List<QuestionAnswerRequest> answers;
  final int time;

  CheckQuestionsRequest({
    required this.answers,
    required this.time,
  });
}

//question answer class
class QuestionAnswerRequest {
  final String questionId;
  final String correct;

  QuestionAnswerRequest({
    required this.questionId,
    required this.correct,
  });
}