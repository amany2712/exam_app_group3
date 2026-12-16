import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/data/data_sources/remote_data_source.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subject_entity.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepo)
 class HomeRepoImpl implements HomeRepo {
  final RemoteDataSource _remoteDataSource;

  HomeRepoImpl({required this._remoteDataSource});

  @override
  Future<BaseResponse<ExamEntity>> getAllExams() {
    // TODO: implement getAllExams
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<SubjectEntity>> getAllSubjects() {
    // TODO: implement getAllSubjects
    throw UnimplementedError();
  }


}