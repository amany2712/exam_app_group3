import 'package:exam_app/features/home/subjects/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'exam_response.g.dart';
@JsonSerializable()
class ExamResponse {
    @JsonKey(name: "_id")
    final String? id;
    @JsonKey(name: "title")
    final String? title;
    @JsonKey(name: "duration")
    final int? duration;
    @JsonKey(name: "subject")
    final String? subject;
    @JsonKey(name: "numberOfQuestions")
    final int? numberOfQuestions;
    @JsonKey(name: "active")
    final bool? active;
    @JsonKey(name: "createdAt")
    final DateTime? createdAt;

    ExamResponse({
        this.id,
        this.title,
        this.duration,
        this.subject,
        this.numberOfQuestions,
        this.active,
        this.createdAt,
    });

    factory ExamResponse.fromJson(Map<String, dynamic> json) => _$ExamResponseFromJson(json);

    Map<String, dynamic> toJson() => _$ExamResponseToJson(this);

    ExamEntity toEntity() {
      return ExamEntity(
        id: id,
        title: title,
        duration: duration,
        subject: subject,
        numberOfQuestions: numberOfQuestions,
        active: active,
      );
    }
}