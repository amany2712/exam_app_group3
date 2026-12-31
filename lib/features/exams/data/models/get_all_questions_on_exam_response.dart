// To parse this JSON data, do
//
//     final getAllQuestionsOnExamResponse = getAllQuestionsOnExamResponseFromJson(jsonString);

import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_all_questions_on_exam_response.g.dart';

GetAllQuestionsOnExamResponse getAllQuestionsOnExamResponseFromJson(String str) => GetAllQuestionsOnExamResponse.fromJson(json.decode(str));

String getAllQuestionsOnExamResponseToJson(GetAllQuestionsOnExamResponse data) => json.encode(data.toJson());

@JsonSerializable()
class GetAllQuestionsOnExamResponse {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "questions")
  final List<Question> questions;

  GetAllQuestionsOnExamResponse({
    required this.message,
    required this.questions,
  });

  factory GetAllQuestionsOnExamResponse.fromJson(Map<String, dynamic> json) => _$GetAllQuestionsOnExamResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllQuestionsOnExamResponseToJson(this);
}

@JsonSerializable()
class Question {
  @JsonKey(name: "_id")
  final String id;
  @JsonKey(name: "question")
  final String question;
  @JsonKey(name: "answers")
  final List<Answer> answers;
  @JsonKey(name: "type")
  final String type;
  @JsonKey(name: "correct")
  final String correct;
  @JsonKey(name: "subject")
  final dynamic subject;
  @JsonKey(name: "exam")
  final dynamic exam;
  @JsonKey(name: "createdAt")
  final DateTime createdAt;

  Question({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.correct,
    required this.subject,
    required this.exam,
    required this.createdAt,
  });

  factory Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionToJson(this);
}

@JsonSerializable()
class Answer {
  @JsonKey(name: "answer")
  final String answer;
  @JsonKey(name: "key")
  final String key;

  Answer({
    required this.answer,
    required this.key,
  });

  factory Answer.fromJson(Map<String, dynamic> json) => _$AnswerFromJson(json);

  Map<String, dynamic> toJson() => _$AnswerToJson(this);
}

//to entity
extension GetAllQuestionsOnExamResponseMapper on GetAllQuestionsOnExamResponse {
  GetAllQuestionsOnExamEntity toEntity() => GetAllQuestionsOnExamEntity(
    message: message,
    questions: questions.map((e) => e.toEntity()).toList(),
  );
}

extension QuestionMapper on Question {
  QuestionEntity toEntity() => QuestionEntity(
    id: id,
    question: question,
    answers: answers.map((e) => e.toEntity()).toList(),
    type: type,
    correct: correct,
    subject: subject,
    exam: exam,
    createdAt: createdAt,
  );
}

extension AnswerMapper on Answer {
  AnswerEntity toEntity() => AnswerEntity(
    answer: answer,
    key: key,
  );
}