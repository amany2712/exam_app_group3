import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subjects_entity.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllSubjectsUsecase {
  HomeRepo _homeRepo;

  GetAllSubjectsUsecase({required this._homeRepo});

  Future<BaseResponse<SubjectsEntity>> call() async {
    return await _homeRepo.getAllSubjects();
  }
}