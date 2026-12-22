import 'dart:developer';

import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/check_questions.dart';
import 'package:exam_app/features/exams/domain/usecases/get_all_questions_on_exam.dart';
import 'package:exam_app/features/exams/domain/usecases/get_exam_by_id.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_event.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamViewModel extends Cubit<ExamState> {
  final GetExamByIdUseCase _getExamByIdUseCase;
  final GetAllQuestionsOnExamUseCase _getAllQuestionsOnExamUseCase;
  final CheckQuestionsUseCase _checkQuestionsUseCase;

  ExamViewModel(
      this._getExamByIdUseCase,
      this._getAllQuestionsOnExamUseCase,
      this._checkQuestionsUseCase
      ):super(ExamState());

// ================= EVENTS =================
  void doEvent (ExamEvent examEvent){
    switch(examEvent) {
      case GetExamByIdEvent():
        _getExamById(examEvent);
      case GetAllQuestionsEvent():
        _getAllQuestionsOnExam(examEvent);
      case CheckQuestionsEvent():
        _CheckQuestions(examEvent);
    }
  }

  // ================= GET EXAM BY ID =================
  Future<void> _getExamById(GetExamByIdEvent event) async{
    emit(
      state.copyWith(
        getExamByIdState: state.getExamByIdState.copyWith(
          isLoading: true,
          clearError: true,
        ),),
    );
    final result = await _getExamByIdUseCase.getExamByIdCall(
      event.examId
    );
    switch (result){
      case SuccessBaseResponse<GetExamByIdEntity>():
        log("--------------:suc ");
        emit(
          state.copyWith(
            getExamByIdState: state.getExamByIdState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            )
          )
        );
      case ErrorBaseResponse<GetExamByIdEntity>():
        emit(
          state.copyWith(
            getExamByIdState: state.getExamByIdState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            )
          )
        );
    }

  }


  // ================= GET ALL QUESTIONS ON EXAM =================
  Future<void> _getAllQuestionsOnExam(GetAllQuestionsEvent event) async{
    emit(
      state.copyWith(
        getAllQuestionsOnExamState: state.getAllQuestionsOnExamState.copyWith(
          isLoading: true,
          clearError: true,
        ),),
    );
    final result = await _getAllQuestionsOnExamUseCase.getAllQuestionsOnExamCall(
        event.examId
    );
    switch (result){
      case SuccessBaseResponse<GetAllQuestionsOnExamEntity>():
        emit(
            state.copyWith(
                getAllQuestionsOnExamState: state.getAllQuestionsOnExamState.copyWith(
                  isLoading: false,
                  data: result.data,
                  clearError: true,
                )
            )
        );
      case ErrorBaseResponse<GetAllQuestionsOnExamEntity>():
        emit(
            state.copyWith(
                getAllQuestionsOnExamState: state.getAllQuestionsOnExamState.copyWith(
                  isLoading: false,
                  errMsg: result.errMessage,
                )
            )
        );
    }

  }


  // ================= CHECK QUESTIONS =================
  Future<void> _CheckQuestions(CheckQuestionsEvent event) async{
    emit(
      state.copyWith(
        checkQuestionsState: state.checkQuestionsState.copyWith(
          isLoading: true,
          clearError: true,
        ),),
    );
    final result = await _checkQuestionsUseCase.checkQuestionsCall(
        event.params
    );
    switch (result){
      case SuccessBaseResponse<CheckQuestionsEntity>():
        emit(
            state.copyWith(
                checkQuestionsState: state.checkQuestionsState.copyWith(
                  isLoading: false,
                  data: result.data,
                  clearError: true,
                )
            )
        );
      case ErrorBaseResponse<CheckQuestionsEntity>():
        emit(
            state.copyWith(
                checkQuestionsState: state.checkQuestionsState.copyWith(
                  isLoading: false,
                  errMsg: result.errMessage,
                )
            )
        );
    }

  }

}