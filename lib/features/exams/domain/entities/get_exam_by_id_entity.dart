import 'package:equatable/equatable.dart';

class GetExamByIdEntity extends Equatable {
  final String message;
  final ExamEntity exam;

  const GetExamByIdEntity({
    required this.message,
    required this.exam,
  });

  @override
  List<Object?> get props => [message, exam];
}

class ExamEntity extends Equatable {
  final String id;
  final String title;
  final int duration;
  final String subject;
  final int numberOfQuestions;
  final bool active;
  final DateTime createdAt;

  const ExamEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.subject,
    required this.numberOfQuestions,
    required this.active,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    duration,
    subject,
    numberOfQuestions,
    active,
    createdAt,
  ];

  bool get isEmpty => id.isEmpty || numberOfQuestions == 0;
}