import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/widgets/empty_data.dart';
import 'package:exam_app/core/widgets/error_message.dart';
import 'package:exam_app/features/exams/data/request_params_class/check_questions_request.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_event.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_state.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_view_model.dart';
import 'package:exam_app/features/exams/presentation/widgets/choose_answer_widget.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_button.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_shimmer.dart';
import 'package:exam_app/features/exams/presentation/widgets/question_progress.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamQuestionsWidget extends StatelessWidget {
  final String examId;

  const ExamQuestionsWidget({
    required this.examId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamViewModel, ExamState>(
      builder: (context, state) {
        final questionsState = state.getAllQuestionsOnExamState;

        if (questionsState.isLoading) {
          return const Center(
            child: ExamShimmer(),
          );
        }

        if (questionsState.errMsg != null) {
          return ErrorMessage(
            message: questionsState.errMsg!,
            onRetry: () {
              context.read<ExamViewModel>().doEvent(
                GetAllQuestionsEvent(examId),
              );
            },
          );
        }

        // Get all questions
        final questions = questionsState.data?.questions ?? [];

        if (questions.isEmpty) {
          return EmptyData();
        }

        final currentIndex = state.currentQuestionIndex;

        //Empty
        if (currentIndex < 0 || currentIndex >= questions.length) {
          return EmptyData();
        }

        // Get current question
        final currentQuestion = questions[currentIndex];

        // Get selected answers for this question only.
        final selectedAnswers = state.selectedAnswers[currentQuestion.id] ?? <String>{};


        // Confirm the actual type value returned by the API.
        final mode = currentQuestion.type.toLowerCase() == AppStrings.multiple
            ? SelectionMode.multiple
            : SelectionMode.single;

        final isFirstQuestion = currentIndex == 0;
        final isLastQuestion = currentIndex == questions.length - 1;

        return Column(
          children: [
            //dynamic QuestionProgress
            QuestionProgress(
              current: currentIndex + 1,
              total: questions.length,
            ),

            const SizedBox(height: 20),

            //Display one question and its answers.
            Expanded(
              child: SingleChildScrollView(
                child: ChooseAnswerWidget(
                  question: currentQuestion.question,
                  options: currentQuestion.answers,
                  selected: selectedAnswers,
                  mode: mode,

                  // Save selected answers in Cubit.
                  onChanged: (answers) {
                    context.read<ExamViewModel>().doEvent(
                      SelectAnswerEvent(
                        questionId: currentQuestion.id,
                        answers: answers,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Navigation buttons.
            Row(
              children: [
                Expanded(
                  child: ExamButton(
                    label: AppStrings.backButtonText,
                    onPressed: () {
                      if (!isFirstQuestion) {
                        context.read<ExamViewModel>().doEvent(
                          PreviousQuestionEvent(),
                        );
                      }
                    },
                  ),
                ),

                const SizedBox(width: 25),

                Expanded(
                  child: ExamButton(
                    label: isLastQuestion
                        ? AppStrings.finish
                        : AppStrings.nextButtonText,
                    onPressed: () {
                      final cubit = context.read<ExamViewModel>();

                      if (cubit.state.checkQuestionsState.isLoading) {
                        ExamShimmer();
                        return;
                      }
                      if (isLastQuestion) {
                        //time will send to api is cubit.elapsedSeconds
                        cubit.submitExam(cubit.elapsedSeconds);
                        // exam submission call check question

                      } else {
                        context.read<ExamViewModel>().doEvent(
                          NextQuestionEvent(),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}