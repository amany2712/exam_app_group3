import 'package:exam_app/features/home/subjects/domain/usecases/get_all_exams_usecase.dart';
import 'package:exam_app/features/home/subjects/domain/usecases/get_all_subjects_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class ViewModel {
  GetAllSubjectsUsecase getAllSubjectsUsecase;
  GetAllExamsUsecase getAllExamsUsecase;

  ViewModel({required this.getAllSubjectsUsecase, required this.getAllExamsUsecase});
}