import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/exams/presentation/style/exam_text_styles.dart';
import 'package:flutter/material.dart';


// "Question X of Y" with a progress line under it.
class QuestionProgress extends StatelessWidget {
  const QuestionProgress({
    super.key,
    required this.current,
    required this.total,
  });

  final int current; // starts at 1
  final int total;

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? (current / total).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${AppStrings.questionText } $current ${AppStrings.ofText} $total',
          textAlign: TextAlign.center,
          style: ExamTextStyles.questionNumber,
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 3,
            color: AppColors.primaryColor,
            backgroundColor: AppColors.txWhiteColor,
          ),
        ),
      ],
    );
  }
}