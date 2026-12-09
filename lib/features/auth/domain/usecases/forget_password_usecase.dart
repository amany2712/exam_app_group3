import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/auth/domain/entities/forget_password_entity.dart';
import 'package:exam_app/features/auth/domain/repo/auth_repo.dart';
import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class ForgetPasswordUsecase {
  AuthRepo authRepo;
  ForgetPasswordUsecase(this.authRepo);
  Future<BaseResponse<ForgetPasswordEntity>> forgetPasswordCall(
  ForgetPasswordRequest request,
) async {
  return await authRepo.forgotPassword(request: request);
}
}