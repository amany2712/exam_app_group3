// To parse this JSON data, do
//
//     final checkQuestionsResponse = checkQuestionsResponseFromJson(jsonString);

import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'check_questions_response.g.dart';

CheckQuestionsResponse checkQuestionsResponseFromJson(String str) => CheckQuestionsResponse.fromJson(json.decode(str));

String checkQuestionsResponseToJson(CheckQuestionsResponse data) => json.encode(data.toJson());

@JsonSerializable()
class CheckQuestionsResponse {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "correct")
  final int correct;
  @JsonKey(name: "wrong")
  final int wrong;
  @JsonKey(name: "total")
  final String total;
  @JsonKey(name: "WrongQuestions")
  final List<WrongQuestion> wrongQuestions;
  @JsonKey(name: "correctQuestions")
  final List<dynamic> correctQuestions;

  CheckQuestionsResponse({
    required this.message,
    required this.correct,
    required this.wrong,
    required this.total,
    required this.wrongQuestions,
    required this.correctQuestions,
  });

  factory CheckQuestionsResponse.fromJson(Map<String, dynamic> json) => _$CheckQuestionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CheckQuestionsResponseToJson(this);
}

@JsonSerializable()
class WrongQuestion {
  @JsonKey(name: "QID")
  final String qid;
  @JsonKey(name: "Question")
  final String question;
  @JsonKey(name: "inCorrectAnswer")
  final String inCorrectAnswer;
  @JsonKey(name: "correctAnswer")
  final String correctAnswer;
  @JsonKey(name: "answers")
  final Answers answers;

  WrongQuestion({
    required this.qid,
    required this.question,
    required this.inCorrectAnswer,
    required this.correctAnswer,
    required this.answers,
  });

  factory WrongQuestion.fromJson(Map<String, dynamic> json) => _$WrongQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$WrongQuestionToJson(this);
}

@JsonSerializable()
class Answers {
  Answers();

  factory Answers.fromJson(Map<String, dynamic> json) => _$AnswersFromJson(json);

  Map<String, dynamic> toJson() => _$AnswersToJson(this);
}

// to entity
extension CheckQuestionsResponseMapper on CheckQuestionsResponse {
  CheckQuestionsEntity toEntity() => CheckQuestionsEntity(
    message: message,
    correct: correct,
    wrong: wrong,
    total: total,
    wrongQuestions: wrongQuestions.map((e) => e.toEntity()).toList(),
    correctQuestions: correctQuestions,
  );
}

extension WrongQuestionMapper on WrongQuestion {
  WrongQuestionEntity toEntity() => WrongQuestionEntity(
    qid: qid,
    question: question,
    inCorrectAnswer: inCorrectAnswer,
    correctAnswer: correctAnswer,
    answers: answers.toEntity(),
  );
}

extension AnswersMapper on Answers {
  AnswersEntity toEntity() => const AnswersEntity();
}