import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/data/models/exam_details_response.dart';
import 'package:exam_app/features/home/subjects/data/models/exams_response.dart';
import 'package:exam_app/features/home/subjects/data/models/subjects_response.dart';

abstract interface class RemoteDataSource {
  Future<BaseResponse<SubjectsResponse>> getAllSubjects();
  Future<BaseResponse<ExamsResponse>> getAllExams( String subjectId);
  Future<BaseResponse<ExamDetailsResponse>> getExamDetails(String examId);

}