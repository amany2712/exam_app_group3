import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exams_entity.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllExamsUsecase {
  HomeRepo homeRepo;

  GetAllExamsUsecase({required this.homeRepo});

  Future<BaseResponse<ExamsEntity>> call() async {
    return await homeRepo.getAllExams();
  }
}