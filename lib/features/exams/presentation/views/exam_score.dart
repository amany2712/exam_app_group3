import 'package:exam_app/config/go_router/app_routes.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_score_ring.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ExamScore extends StatelessWidget {
  int correct;
  int wrong;
  String total;
  ExamScore({required this.correct, required this.wrong, required this.total, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.examScore, style: AppTextTheme.headline1,),),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 25,),
                Text(AppStrings.yourScore, style: AppTextTheme.bodyText2.copyWith(fontWeight: FontWeight.bold),),
                const SizedBox(height: 25,),
                //exam score ring widget
                ExamScoreRing(correct: correct, incorrect: wrong),
                const SizedBox(height: 35,),
                ElevatedButton(onPressed: (){
                  context.push(AppRoutes.result);
                }, child: Text(AppStrings.showResults)),
                const SizedBox(height: 15,),
                ElevatedButton(onPressed: (){
                  context.push(AppRoutes.home);
                }, child: Text(AppStrings.startAgain)),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
