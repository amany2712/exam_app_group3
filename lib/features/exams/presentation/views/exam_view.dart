import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/app_routes.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/widgets/empty_data.dart';
import 'package:exam_app/core/widgets/error_message.dart';
import 'package:exam_app/features/exams/domain/entities/check_questions_entity.dart';
import 'package:exam_app/features/exams/domain/entities/get_exam_by_id_entity.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_event.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_state.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_view_model.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_questions_widget.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_shimmer.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_timer.dart';
import 'package:exam_app/features/exams/presentation/widgets/time_out_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class ExamView extends StatelessWidget {
  final String examId;
  const ExamView({required this.examId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewModel>(
      create: (context) => getIt<ExamViewModel>()
        ..doEvent(GetExamByIdEvent(examId))
        ..doEvent(GetAllQuestionsEvent(examId)),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: BlocConsumer<ExamViewModel, ExamState>(
              listenWhen: (previous, current) =>
                  previous.checkQuestionsState != current.checkQuestionsState,

              listener: (context, state) {
                final result = state.checkQuestionsState;

                if (result.isLoading) {
                  ExamShimmer();
                  return;
                }

                if (result.errMsg != null) {
                  ErrorMessage(message: result.errMsg!);
                  return;
                }

                if (result.data != null) {
                  final CheckQuestionsEntity score = result.data!;
                  context.pushReplacementNamed(
                    AppRoutes.scoreView,
                    extra: {
                      AppStrings.correct: score.correct,
                      AppStrings.wrong: score.wrong,
                      AppStrings.total: score.total,
                    },
                  );
                }
              },

              builder: (context, state) {
                final BaseState<GetExamByIdEntity> examState =
                    state.getExamByIdState;

                // Loading
                if (examState.isLoading) {
                  return const Center(
                    //CircularProgressIndicator(color: AppColors.primaryColor,),
                    child: ExamShimmer(),
                  );
                }
                // Error
                if (examState.errMsg != null) {
                  return ErrorMessage(
                    message: examState.errMsg!,
                    onRetry: () {
                      //call api again
                      context.read<ExamViewModel>().doEvent(
                        GetExamByIdEvent(examId),
                      );
                      //Navigator.of(context).pop();
                    },
                  );
                }
                // Empty
                var exam = examState.data?.exam; //ExamEntity

                if (exam == null || exam.isEmpty) {
                  return EmptyData();
                }
                // Success
                if (examState.data != null) {
                  exam = examState.data!.exam;
                  return Column(
                    children: [
                      // Exam title and timer
                      Row(
                        children: [
                          BackButtonIcon(),
                          Expanded(
                            child: Text(
                              exam.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          ExamTimer(
                            duration: Duration(minutes: exam.duration),
                            //time for api
                            onTick: (seconds) {
                              context.read<ExamViewModel>().updateElapsedTime(seconds);
                            },
                            onFinished: () {
                              final cubit = context.read<ExamViewModel>();

                              cubit.submitExam(
                                Duration(minutes: exam!.duration).inSeconds,
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      Expanded(child: ExamQuestionsWidget(examId: examId)),
                    ],
                  );
                }
                return ErrorMessage(message: AppStrings.tryAgainText);
              },
            ),
          ),
        ),
      ),
    );
  }
}
