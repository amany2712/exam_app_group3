sealed class SubjectsEvent {}

class GetAllSubjectsEvent extends SubjectsEvent {}

class GetAllExamsEvent extends SubjectsEvent {
  final String subjectId;

  GetAllExamsEvent({
    required this.subjectId,
  });
}

class GetExamDetailsEvent extends SubjectsEvent {
  final String examId;

  GetExamDetailsEvent({
    required this.examId,
  });
}