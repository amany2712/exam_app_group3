import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/domain/entities/verify_reset_code_entity.dart';
import 'package:exam_app/features/auth/domain/repo/auth_repo.dart';
import 'package:exam_app/features/auth/domain/request_params_class/verify_reset_code_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class VErifyResetCodeUsecase {
  AuthRepo authRepo;
  VErifyResetCodeUsecase(this.authRepo);
Future<BaseResponse<VerifyResetCodeEntity>> verifyResetCodeCall(
  VerifyResetCodeRequest request,
) async {
  return await authRepo.verifyResetCode(request: request);
}
}