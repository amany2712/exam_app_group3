import 'package:exam_app/features/home/subjects/domain/usecases/get_all_exams_usecase.dart';
import 'package:exam_app/features/home/subjects/domain/usecases/get_all_subjects_usecase.dart';
import 'package:exam_app/features/home/subjects/domain/usecases/get_exam_details.dart';
import 'package:injectable/injectable.dart';

@injectable
class ViewModel {
  GetAllSubjectsUsecase getAllSubjectsUsecase;
  GetAllExamsUsecase getAllExamsUsecase;
  GetExamDetailsUseCase getExamDetailsUseCase;

  ViewModel({
    required this.getAllSubjectsUsecase,
    required this.getAllExamsUsecase,
    required this.getExamDetailsUseCase,
  });
}
