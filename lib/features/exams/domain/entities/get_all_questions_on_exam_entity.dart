import 'package:equatable/equatable.dart';

class GetAllQuestionsOnExamEntity extends Equatable {
  final String message;
  final List<QuestionEntity> questions;

  const GetAllQuestionsOnExamEntity({
    required this.message,
    required this.questions,
  });

  @override
  List<Object?> get props => [message, questions];

  bool get isEmpty => questions.isEmpty;
}

class QuestionEntity extends Equatable {
  final String id;
  final String question;
  final List<AnswerEntity> answers;
  final String type;
  final String correct;
  final dynamic subject;
  final dynamic exam;
  final DateTime createdAt;

  const QuestionEntity({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.correct,
    required this.subject,
    required this.exam,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    question,
    answers,
    type,
    correct,
    subject,
    exam,
    createdAt,
  ];


}

class AnswerEntity extends Equatable {
  final String answer;
  final String key;

  const AnswerEntity({
    required this.answer,
    required this.key,
  });

  @override
  List<Object?> get props => [answer, key];
}