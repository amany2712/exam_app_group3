import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/request_params.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';
import 'package:exam_app/features/exams/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamById {
  final ExamRepo _repo;

  GetExamById({required this._repo});

  Future<BaseResponse<GetExamByIdEntity>> getExamByIdCall(ExamRequestParams<String> params ) async {
    return await _repo.getExamByID(params: params);

  }

}