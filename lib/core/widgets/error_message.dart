import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_button.dart';
import 'package:flutter/material.dart';


// Centered error message. The retry button appears if onRetry is given.
// take error message and the try again function
class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 56, color: AppColors.txRedColor),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextTheme.question,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ExamButton(label: AppStrings.tryAgainText, onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}