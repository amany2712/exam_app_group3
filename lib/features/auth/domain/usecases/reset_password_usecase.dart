import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/domain/entities/reset_password_entity.dart';
import 'package:exam_app/features/auth/domain/repo/auth_repo.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class ResetPasswordUsecase {
  AuthRepo authRepo;
  ResetPasswordUsecase(this.authRepo);
Future<BaseResponse<ResetPasswordEntity>> resetPasswordCall(
  ResetPasswordRequest request,
) async {
  return await authRepo.resetPassword(request: request);
}
}