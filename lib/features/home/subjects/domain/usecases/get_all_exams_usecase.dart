import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exams_entity.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllExamsUsecase {
  HomeRepo _homeRepo;

  GetAllExamsUsecase({required this._homeRepo});

  Future<BaseResponse<ExamsEntity>> call(String subjectId) async {
    return await _homeRepo.getAllExams(subjectId);
  }
}