import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthViewModel extends Cubit<AuthState> {
  final SignUpUseCase _signUpUseCase;
  final SignInUseCase _signInUseCase;
  AuthViewModel(this._signUpUseCase, this._signInUseCase) : super(AuthState());

  void doEvent(AuthEvent authEvent){
    switch(authEvent){
      case SignUpEvent():
        _getSignUpResponse(authEvent.userData);
      case SignInEvent():
        _getSignInResponse(authEvent.userData);
    }
  }


  Future<void> _getSignUpResponse(SignUpRequest userData) async {
    emit(state.copyWith(authState: state.authState.copyWith(isLoading: true)));

    BaseResponse<AuthEntity> apiResult = await _signUpUseCase.signUpCall(userData);

    switch (apiResult) {
      case SuccessBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
              authState: state.authState.copyWith(
                isLoading: false,
                data: apiResult.data,
              )),
        );

      case ErrorBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
              authState: state.authState.copyWith(
                isLoading: false,
                errMsg: apiResult.errMessage
              )),
        );
    }
  }

  Future<void> _getSignInResponse(SignInRequest userData) async {
    emit(state.copyWith(authState: state.authState.copyWith(isLoading: true)));

    BaseResponse<AuthEntity> apiResult = await _signInUseCase.signInCall(userData);

    switch (apiResult) {
      case SuccessBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
              authState: state.authState.copyWith(
                isLoading: false,
                data: apiResult.data,
              )),
        );

      case ErrorBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
              authState: state.authState.copyWith(
                isLoading: false,
                errMsg: apiResult.errMessage
              )),
        );
    }
  }



}
