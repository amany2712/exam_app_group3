import 'package:exam_app/features/home/subjects/domain/entities/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_response.g.dart';
@JsonSerializable()
class SubjectResponse {
    @JsonKey(name: "_id")
    final String? id;
    @JsonKey(name: "name")
    final String? name;
    @JsonKey(name: "icon")
    final String? icon;
    @JsonKey(name: "createdAt")
    final DateTime? createdAt;

    SubjectResponse({
        this.id,
        this.name,
        this.icon,
        this.createdAt,
    });

    factory SubjectResponse.fromJson(Map<String, dynamic> json) => _$SubjectResponseFromJson(json);

    Map<String, dynamic> toJson() => _$SubjectResponseToJson(this);

    SubjectEntity toEntity() {
      return SubjectEntity(
        id: id,
        name: name,
        image: icon,
      );
    }
}