import 'package:equatable/equatable.dart';

class ExamEntity extends Equatable {
  final String? id;
  final String? title;
  final int? numberOfQuestions;
  final int? duration;
  final String? subject;
  final bool? active;


  const ExamEntity({
    this.id,
    this.title, 
    this.numberOfQuestions, 
    this.duration, 
    this.subject, 
    this.active
    });

  @override
  List<Object?> get props => [
    id, 
    title, 
    numberOfQuestions, 
    duration, 
    subject, 
    active];

}