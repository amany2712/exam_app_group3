import 'package:equatable/equatable.dart';
import 'package:exam_app/features/home/subjects/domain/entities/meta_data_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subject_entity.dart';

class SubjectsEntity extends Equatable {
  final String? message;
  final MetadataEntity? metadata;
  final List<SubjectEntity>? subjects;

  SubjectsEntity({
    this.message,
    this.metadata,
    this.subjects,
  });
  @override
  List<Object?> get props => [
    message, 
    metadata, 
    subjects];
}