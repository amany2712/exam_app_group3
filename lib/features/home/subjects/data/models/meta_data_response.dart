import 'package:exam_app/features/home/subjects/domain/entities/meta_data_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meta_data_response.g.dart';

@JsonSerializable()
class Metadata {
    @JsonKey(name: "currentPage")
    final int? currentPage;
    @JsonKey(name: "numberOfPages")
    final int? numberOfPages;
    @JsonKey(name: "limit")
    final int? limit;

    Metadata({
        this.currentPage,
        this.numberOfPages,
        this.limit,
    });

    factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);

    Map<String, dynamic> toJson() => _$MetadataToJson(this);

    MetadataEntity toEntity() {
      return MetadataEntity(
        currentPage: currentPage,
        numberOfPages: numberOfPages,
        limit: limit,
      );
    }
}