import 'package:exam_app/features/home/subjects/data/models/subjects_response.dart';

abstract class RemoteDataSource {
  Future<SubjectsResponse> getAllSubjects();
}