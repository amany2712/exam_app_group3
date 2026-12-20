import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ExamDetailsView extends StatelessWidget {
  final String subjectName;
  final String title;
   final int? numberOfQuestions;
   final int? duration;
  const ExamDetailsView({
    super.key,
     required this.subjectName, 
     required this.title, 
    required this.numberOfQuestions, 
    required this.duration
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}