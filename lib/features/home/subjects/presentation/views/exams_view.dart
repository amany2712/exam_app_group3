import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ExamsView extends StatelessWidget {
   final String subjectId;
   final String? subjectName;
   final String? subjectImage;

  const ExamsView({
    super.key,
    required this.subjectId,
    this.subjectName,
    this.subjectImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
}