import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllSubjectsUsecase {
  HomeRepo homeRepo;

  GetAllSubjectsUsecase({required this.homeRepo});
}