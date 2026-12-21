import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/data/data_sources/remote_data_source.dart';
import 'package:exam_app/features/home/subjects/data/models/exam_details_response.dart';
import 'package:exam_app/features/home/subjects/data/models/exams_response.dart';
import 'package:exam_app/features/home/subjects/data/models/subjects_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_details_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exams_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subjects_entity.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepo)
 class HomeRepoImpl implements HomeRepo {
  final RemoteDataSource _remoteDataSource;

  HomeRepoImpl({required this._remoteDataSource});

  @override
  Future<BaseResponse<ExamsEntity>> getAllExams( String subjectId,) async{
    final response = await _remoteDataSource.getAllExams( subjectId );
    switch (response) {
      case SuccessBaseResponse<ExamsResponse>():
        return SuccessBaseResponse<ExamsEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<ExamsResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<SubjectsEntity>> getAllSubjects() async {
    final response = await _remoteDataSource.getAllSubjects();
    switch (response) {
      case SuccessBaseResponse<SubjectsResponse>():
        return SuccessBaseResponse<SubjectsEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<SubjectsResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<ExamDetailsEntity>> getExamDetails(String examId) async {
    final response = await _remoteDataSource.getExamDetails(examId);
    switch (response) {
      case SuccessBaseResponse<ExamDetailsResponse>():
        return SuccessBaseResponse<ExamDetailsEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<ExamDetailsResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }


}