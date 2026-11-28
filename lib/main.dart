import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/theme/app_theme.dart';
import 'package:exam_app/features/auth/presentation/views/sign_in_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
import 'package:flutter/material.dart';

void main (){
  configureDependencies();
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exam App',
      theme: AppTheme.lightTheme,
      home: SignInView()
    );
  }
}