import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_details_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exams_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subjects_entity.dart';

abstract interface class HomeRepo {
  Future<BaseResponse<SubjectsEntity>> getAllSubjects();
  Future<BaseResponse<ExamsEntity>> getAllExams(String subjectId);
  Future<BaseResponse<ExamDetailsEntity>> getExamDetails(String examId);
}