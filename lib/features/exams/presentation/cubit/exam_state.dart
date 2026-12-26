import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_state.freezed.dart';

@freezed
abstract class ExamState with _$ExamState {
  const factory ExamState({
    @Default(BaseState<GetExamByIdEntity>())
    BaseState<GetExamByIdEntity> getExamByIdState,

    @Default(BaseState<GetAllQuestionsOnExamEntity>())
    BaseState<GetAllQuestionsOnExamEntity> getAllQuestionsOnExamState,

    @Default(BaseState<CheckQuestionsEntity>())
    BaseState<CheckQuestionsEntity> checkQuestionsState,

    @Default(0)
    int currentQuestionIndex,

    @Default({})
    Map<String, Set<String>> selectedAnswers,

  }) = _ExamState;
}