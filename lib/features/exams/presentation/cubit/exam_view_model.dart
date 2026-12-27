import 'dart:developer';

import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request.dart';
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

  int elapsedSeconds = 0;

  void updateElapsedTime(int seconds) {
    elapsedSeconds = seconds;
  }

  //all answers


// ================= EVENTS =================
  void doEvent (ExamEvent examEvent){
    switch(examEvent) {
      case GetExamByIdEvent():
        _getExamById(examEvent);
      case GetAllQuestionsEvent():
        _getAllQuestionsOnExam(examEvent);
      case CheckQuestionsEvent():
        _checkQuestions(examEvent);
      case NextQuestionEvent():
        _nextQuestion();
      case PreviousQuestionEvent():
        _previousQuestion();
      case SelectAnswerEvent():
        _selectAnswer(examEvent);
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
  Future<void> _checkQuestions(CheckQuestionsEvent event) async{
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

  // ================= SELECT ANSWER =================
  void _selectAnswer(SelectAnswerEvent event) {
    final updatedAnswers = Map<String, Set<String>>.from(
      state.selectedAnswers,
    );

    updatedAnswers[event.questionId] = event.answers;

    emit(
      state.copyWith(selectedAnswers: updatedAnswers),
    );
  }

  // ================= NEXT QUESTION =================
  void _nextQuestion() {
    final questions =
        state.getAllQuestionsOnExamState.data?.questions;

    if (questions == null || questions.isEmpty) return;

    if (state.currentQuestionIndex < questions.length - 1) {
      emit(
        state.copyWith(
          currentQuestionIndex: state.currentQuestionIndex + 1,
        ),
      );
    }
  }

  // ================= PREVIOUS QUESTION =================
  void _previousQuestion() {
    if (state.currentQuestionIndex > 0) {
      emit(
        state.copyWith(
          currentQuestionIndex: state.currentQuestionIndex - 1,
        ),
      );
    }
  }

  // ================= SUBMIT EXAM =================
  void submitExam(int time) {
    //to prevent the api called twice in the same time
    if (state.checkQuestionsState.isLoading ||
        state.checkQuestionsState.data != null) {
      return;
    }
    final List<QuestionAnswerRequest> answers =
    state.selectedAnswers.entries.map((entry) {
      return QuestionAnswerRequest(
        questionId: entry.key,
        correct: entry.value.join(','),
      );
    }).toList();

    final request = CheckQuestionsRequest(
      answers: answers,
      time: time,
    );
    print('Request body: ${request.toJson()}');
    doEvent(CheckQuestionsEvent(request));
  }
}