import 'package:equatable/equatable.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_entity.dart';

class ExamDetailsEntity extends Equatable {
  final String? message;
  final ExamEntity? exam;



  const ExamDetailsEntity({
    this.message,
    this.exam
  });

  @override
  List<Object?> get props => [
    message,
    exam
  ];

}
  