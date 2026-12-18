import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_up_usecase.dart';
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
      ) : super(AuthState.initial());

  void doEvent(AuthEvent authEvent) {
    switch (authEvent) {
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
        _signUp(authEvent.userData);
      case SignInEvent():
        _signIn(authEvent.userData, rememberMe: authEvent.rememberMe);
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

  Future<void> _signUp(SignUpRequest userData) async {
    emit(state.copyWith(
      authState: state.authState.copyWith(
        isLoading: true,
        errMsg: null,
        data: null,
      ),
    ));

    final apiResult = await _signUpUseCase.signUpCall(userData);

    switch (apiResult) {
      case SuccessBaseResponse<AuthEntity>():
      // Sign up does not create a session, so no token is saved here.
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: null,
            data: apiResult.data,
          ),
        ));
      case ErrorBaseResponse<AuthEntity>():
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: apiResult.errMessage,
            data: null,
          ),
        ));
    }
  }

  Future<void> _signIn(
      SignInRequest userData, {
        required bool rememberMe,
      }) async {
    emit(state.copyWith(
      authState: state.authState.copyWith(
        isLoading: true,
        errMsg: null,
        data: null,
      ),
    ));

    final apiResult = await _signInUseCase.signInCall(userData);

    switch (apiResult) {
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
            _emit(isLoading: false, errMsg: AppStrings.unExpectedServerResponse);
            return;
          }
          // Save BEFORE emitting success so the router/Home already has it.
          // persist == true only when "Remember me" was ticked.
          await _tokenStorage.saveToken(token, persist: rememberMe);
        }
        _emit(isLoading: false, data: apiResult.data);

        final token = apiResult.data.token;
        if (token == null || token.isEmpty) {
          emit(state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              errMsg: AppStrings.unExpectedServerResponse,
              data: null,
            ),
          ));
          return;
        }
        // Save BEFORE emitting success so the router/Home already has it.
        // persist == true only when "Remember me" was ticked.
        await _tokenStorage.saveToken(token, persist: rememberMe);
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: null,
            data: apiResult.data,
          ),
        ));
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
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: apiResult.errMessage,
            data: null,
          ),
        ));
    }
  }


  // ================= FORGET PASSWORD =================

  Future<void> _forgetPassword(
    ForgetPasswordEvent event,
  ) async {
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

  Future<void> _verifyResetCode(
    VerifyResetCodeEvent event,
  ) async {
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

  Future<void> _resetPassword(
    ResetPasswordEvent event,
  ) async {
    emit(
      state.copyWith(
        resetPasswordState: state.resetPasswordState.copyWith(
          isLoading: true,
          clearError: true,
        )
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
}