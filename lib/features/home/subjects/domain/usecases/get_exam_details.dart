import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_details_entity.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamDetailsUseCase {
  final HomeRepo _homeRepo;

  GetExamDetailsUseCase({required this._homeRepo});

  Future<BaseResponse<ExamDetailsEntity>> call(String examId) async {
    return await _homeRepo.getExamDetails(examId);
  }
}