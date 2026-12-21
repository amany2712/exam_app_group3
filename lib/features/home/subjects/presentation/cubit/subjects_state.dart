import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/home/subjects/domain/entities/subjects_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exams_entity.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_details_entity.dart';

part 'subjects_state.freezed.dart';

@freezed
abstract class SubjectsState with _$SubjectsState {
  const factory SubjectsState({
    @Default(BaseState<SubjectsEntity>())
    BaseState<SubjectsEntity> subjectsState,

    @Default(BaseState<ExamsEntity>())
    BaseState<ExamsEntity> examsState,

    @Default(BaseState<ExamDetailsEntity>())
    BaseState<ExamDetailsEntity> examDetailsState,
  }) = _SubjectsState;
}