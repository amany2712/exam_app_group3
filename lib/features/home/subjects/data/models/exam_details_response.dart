import 'package:exam_app/features/home/subjects/data/models/exam_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_details_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exam_details_response.g.dart';

@JsonSerializable()
class ExamDetailsResponse {
  @JsonKey(name: "message")
  final String? message;

  @JsonKey(name: "exam")
  final ExamResponse? exam;

  ExamDetailsResponse({
    this.message,
    this.exam,
  });

  factory ExamDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$ExamDetailsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ExamDetailsResponseToJson(this);

  ExamDetailsEntity toEntity() {
    return ExamDetailsEntity(
      message: message,
      exam: exam?.toEntity(),
    );
  }
}