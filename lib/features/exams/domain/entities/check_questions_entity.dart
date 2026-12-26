import 'package:equatable/equatable.dart';

class CheckQuestionsEntity extends Equatable {
  final String message;
  final int correct;
  final int wrong;
  final String total;
  final List<WrongQuestionEntity> wrongQuestions;
  final List<dynamic> correctQuestions;

  const CheckQuestionsEntity({
    required this.message,
    required this.correct,
    required this.wrong,
    required this.total,
    required this.wrongQuestions,
    required this.correctQuestions,
  });

  @override
  List<Object?> get props => [
    message,
    correct,
    wrong,
    total,
    wrongQuestions,
    correctQuestions,
  ];
}

class WrongQuestionEntity extends Equatable {
  final String qid;
  final String question;
  final String inCorrectAnswer;
  final String correctAnswer;
  final AnswersEntity answers;

  const WrongQuestionEntity({
    required this.qid,
    required this.question,
    required this.inCorrectAnswer,
    required this.correctAnswer,
    required this.answers,
  });

  @override
  List<Object?> get props => [
    qid,
    question,
    inCorrectAnswer,
    correctAnswer,
    answers,
  ];
}

class AnswersEntity extends Equatable {
  const AnswersEntity();

  @override
  List<Object?> get props => [];
}