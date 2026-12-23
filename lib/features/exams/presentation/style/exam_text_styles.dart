import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// Text styles for the exam screen.
abstract final class ExamTextStyles {
  // question text style"
  static TextStyle question = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.25,
    color: AppColors.txBlackColor,
  );

  // answer text style.
  static TextStyle option = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.txBlackColor,
  );

  // number of question style "Question 2 of 20"
  static TextStyle questionNumber = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.txGreyColor,
  );
}