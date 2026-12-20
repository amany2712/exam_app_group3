import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_event.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_state.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_view_model.dart';
import 'package:exam_app/features/home/subjects/presentation/widgets/exams_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExamsView extends StatelessWidget {
   final String subjectId;
   final String subjectName;
   final String subjectImage;

  const ExamsView({
    super.key,
    required this.subjectId,
    required this.subjectName,
    required this.subjectImage,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SubjectsViewModel>(
      create: (context) => getIt<SubjectsViewModel>()..doEvent(GetAllExamsEvent(subjectId: subjectId)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
          subjectName,
          style: AppTextTheme.headline1,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              
Expanded(
  child: BlocBuilder<SubjectsViewModel, SubjectsState>(
    builder: (context, state) {
      final examsState = state.examsState;

      // Loading
      if (examsState.isLoading) {
        return const Center(
          child: CircularProgressIndicator(
            color: AppColors.primaryColor,
          ),
        );
      }

      // Error
      if (examsState.errMsg != null) {
        return Center(
          child: Text(examsState.errMsg!),
        );
      }

      // Get exams
      final exams = examsState.data?.exams ?? [];

      // Empty
      if (exams.isEmpty) {
        return const Center(
          child: Text(AppStrings.examError),
        );
      }

      // Success
      return ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];

          return ExamsItem(
            subjectImage: subjectImage,
            title: exam.title ?? '',
            numberOfQuestions: exam.numberOfQuestions,
            duration: exam.duration,
            onTap: () {
              // Navigate to exam details later
              context.push(AppRoutes.examDetails,
              extra:{
                AppStrings.duration : exam.duration,
                AppStrings.numberOfQuestions :exam.numberOfQuestions,
                AppStrings.subjectName : subjectName,
                AppStrings.title :exam.title,
                AppStrings.id :exam.id,
                AppStrings.subjectImage : subjectImage
              } );
            },
          );
        },
      );
    },
  ),
),

              
            ],
          ),
        ),
      ),
      );
  }
}