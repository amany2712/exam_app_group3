import 'package:exam_app/features/home/subjects/data/models/meta_data_response.dart';
import 'package:exam_app/features/home/subjects/data/models/subject_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subjects_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'subjects_response.g.dart';
@JsonSerializable()
class SubjectsResponse  {
    @JsonKey(name: "message")
    final String? message;
    @JsonKey(name: "metadata")
    final Metadata? metadata;
    @JsonKey(name: "subjects")
    final List<SubjectResponse>? subjects;

    SubjectsResponse({
        this.message,
        this.metadata,
        this.subjects,
    });

    factory SubjectsResponse .fromJson(Map<String, dynamic> json) => _$SubjectsResponseFromJson(json);

    Map<String, dynamic> toJson() => _$SubjectsResponseToJson(this);

    SubjectsEntity toEntity() {
      return SubjectsEntity(
        message: message,
        metadata: metadata?.toEntity(),
        subjects: subjects?.map((subject) => subject.toEntity()).toList(),
      );
    }


}