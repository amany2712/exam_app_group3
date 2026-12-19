import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/vserify_reset_code.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthViewModel extends Cubit<AuthState> {
  final SignUpUseCase _signUpUseCase;
  final SignInUseCase _signInUseCase;
  final TokenStorage _tokenStorage;
  final ForgetPasswordUsecase _forgetPasswordUseCase;
  final VErifyResetCodeUsecase _verifyResetCodeUseCase;
  final ResetPasswordUsecase _resetPasswordUseCase;

  AuthViewModel(
      this._signUpUseCase,
      this._signInUseCase,
      this._tokenStorage,
      this._forgetPasswordUseCase,
      this._verifyResetCodeUseCase,
      this._resetPasswordUseCase,
      ) : super(AuthState());

  void doEvent(AuthEvent authEvent) {
    switch (authEvent) {
      case SignUpEvent():
        _handle(() => _signUpUseCase.signUpCall(authEvent.userData));
      case SignInEvent():
        _handle(
              () => _signInUseCase.signInCall(authEvent.userData),
          isSignIn: true,
          rememberMe: authEvent.rememberMe,
        );
      case ForgetPasswordEvent():
        _forgetPassword(authEvent);
      case VerifyResetCodeEvent():
        _verifyResetCode(authEvent);
      case ResetPasswordEvent():
        _resetPassword(authEvent);
    }
  }

  // ================= SIGN IN / SIGN UP =================

  Future<void> _handle(
      Future<BaseResponse<AuthEntity>> Function() call, {
        bool isSignIn = false,
        bool rememberMe = false,
      }) async {
    _emit(isLoading: true);

    final apiResult = await call();

    switch (apiResult) {
      case SuccessBaseResponse<AuthEntity>():
        if (isSignIn) {
          final token = apiResult.data.token;
          if (token == null || token.isEmpty) {
            _emit(
              isLoading: false,
              errMsg: AppStrings.unExpectedServerResponse,
            );
            return;
          }
          // Save BEFORE emitting success so the router/Home already has it.
          // persist == true only when "Remember me" was ticked.
          await _tokenStorage.saveToken(token, persist: rememberMe);
        }
        // Sign up does not create a session, so no token is saved there.
        _emit(isLoading: false, data: apiResult.data);
      case ErrorBaseResponse<AuthEntity>():
        _emit(isLoading: false, errMsg: apiResult.errMessage);
    }
  }

  // Builds a FRESH BaseState each time. BaseState.copyWith uses
  // `errMsg ?? this.errMsg`, so it can never clear an old error: a retry that
  // succeeds would still carry the previous error message.
  void _emit({required bool isLoading, String? errMsg, AuthEntity? data}) {
    emit(state.copyWith(
      authState: BaseState<AuthEntity>(
        isLoading: isLoading,
        errMsg: errMsg,
        data: data,
      ),
    ));
  }

  // ================= FORGET PASSWORD =================

  Future<void> _forgetPassword(ForgetPasswordEvent event) async {
    emit(
      state.copyWith(
        forgotPasswordState: state.forgotPasswordState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _forgetPasswordUseCase.forgetPasswordCall(
      event.request,
    );

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            forgotPasswordState: state.forgotPasswordState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse():
        emit(
          state.copyWith(
            forgotPasswordState: state.forgotPasswordState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }

  // ================= VERIFY RESET CODE =================

  Future<void> _verifyResetCode(VerifyResetCodeEvent event) async {
    emit(
      state.copyWith(
        verifyResetCodeState: state.verifyResetCodeState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _verifyResetCodeUseCase.verifyResetCodeCall(
      event.request,
    );

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            verifyResetCodeState: state.verifyResetCodeState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse():
        emit(
          state.copyWith(
            verifyResetCodeState: state.verifyResetCodeState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }

  // ================= RESET PASSWORD =================

  Future<void> _resetPassword(ResetPasswordEvent event) async {
    emit(
      state.copyWith(
        resetPasswordState: state.resetPasswordState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _resetPasswordUseCase.resetPasswordCall(
      event.request,
    );

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            resetPasswordState: state.resetPasswordState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse():
        emit(
          state.copyWith(
            resetPasswordState: state.resetPasswordState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }
}