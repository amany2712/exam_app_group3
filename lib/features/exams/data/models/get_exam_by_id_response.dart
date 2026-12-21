
// To parse this JSON data, do
//
//     final getExamByIdResponse = getExamByIdResponseFromJson(jsonString);

import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_exam_by_id_response.g.dart';

GetExamByIdResponse getExamByIdResponseFromJson(String str) => GetExamByIdResponse.fromJson(json.decode(str));

String getExamByIdResponseToJson(GetExamByIdResponse data) => json.encode(data.toJson());

@JsonSerializable()
class GetExamByIdResponse {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "exam")
  final Exam exam;

  GetExamByIdResponse({
    required this.message,
    required this.exam,
  });

  factory GetExamByIdResponse.fromJson(Map<String, dynamic> json) => _$GetExamByIdResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetExamByIdResponseToJson(this);
}

@JsonSerializable()
class Exam {
  @JsonKey(name: "_id")
  final String id;
  @JsonKey(name: "title")
  final String title;
  @JsonKey(name: "duration")
  final int duration;
  @JsonKey(name: "subject")
  final String subject;
  @JsonKey(name: "numberOfQuestions")
  final int numberOfQuestions;
  @JsonKey(name: "active")
  final bool active;
  @JsonKey(name: "createdAt")
  final DateTime createdAt;

  Exam({
    required this.id,
    required this.title,
    required this.duration,
    required this.subject,
    required this.numberOfQuestions,
    required this.active,
    required this.createdAt,
  });

  factory Exam.fromJson(Map<String, dynamic> json) => _$ExamFromJson(json);

  Map<String, dynamic> toJson() => _$ExamToJson(this);
}

//to entity
extension GetExamByIdResponseMapper on GetExamByIdResponse {
  GetExamByIdEntity toEntity() => GetExamByIdEntity(
    message: message,
    exam: exam.toEntity(),
  );
}

extension ExamMapper on Exam {
  ExamEntity toEntity() => ExamEntity(
    id: id,
    title: title,
    duration: duration,
    subject: subject,
    numberOfQuestions: numberOfQuestions,
    active: active,
    createdAt: createdAt,
  );
}