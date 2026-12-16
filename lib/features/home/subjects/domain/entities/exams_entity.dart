import 'package:equatable/equatable.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/meta_data_entity.dart';

class ExamsEntity extends Equatable {
  final String? message;
  final MetadataEntity? metadata;
  final List<ExamEntity>? exams;

  ExamsEntity({
    this.message,
    this.metadata,
    this.exams,
  });
  @override
  List<Object?> get props => [
    message, 
    metadata, 
    exams];
}