import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subject_entity.dart';

abstract class HomeRepo {
  Future<BaseResponse<SubjectEntity>> getAllSubjects();
  Future<BaseResponse<ExamEntity>> getAllExams();
}