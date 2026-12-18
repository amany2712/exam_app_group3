import 'package:exam_app/features/home/subjects/data/models/exam_response.dart';
import 'package:exam_app/features/home/subjects/data/models/meta_data_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exams_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exams_response.g.dart';

@JsonSerializable()
class ExamsResponse {
    @JsonKey(name: "message")
    final String? message;
    @JsonKey(name: "metadata")
    final Metadata? metadata;
    @JsonKey(name: "exams")
    final List<ExamResponse>? exams;

    ExamsResponse({
        this.message,
        this.metadata,
        this.exams,
    });

    factory ExamsResponse.fromJson(Map<String, dynamic> json) => _$ExamsResponseFromJson(json);

    Map<String, dynamic> toJson() => _$ExamsResponseToJson(this);

    ExamsEntity toEntity() {
      return ExamsEntity(
        message: message,
        metadata: metadata?.toEntity(),
        exams: exams?.map((exam) => exam.toEntity()).toList(),
      );
    }
}