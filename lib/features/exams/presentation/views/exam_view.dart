import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ExamView extends StatelessWidget {
  final String examId;
  const ExamView({required this.examId, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.primaryColor,);
  }
}
