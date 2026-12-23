import 'dart:developer';
import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/app_routes.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:exam_app/features/home/subjects/domain/entities/exam_details_entity.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_event.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_state.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExamDetailsView extends StatelessWidget {
  final String subjectName;
  final String title;
   final int? numberOfQuestions;
   final int? duration;
   final String id;
   final String subjectImage;
  const ExamDetailsView({
    super.key,
     required this.subjectName, 
     required this.title, 
    required this.numberOfQuestions, 
    required this.duration,
    required this.id,
    required this.subjectImage
    });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SubjectsViewModel>(
      create: (context) => getIt<SubjectsViewModel>()..doEvent(GetExamDetailsEvent(examId: id)),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.network(
                        subjectImage,
                        width: 40,
                        height: 40,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.menu_book,
                            size: 40,
                            color: AppColors.txGreyColor,
                          );
                        },
                      ),
                      SizedBox(width: 16,),
                      Text(
                      subjectName,
                      style: AppTextTheme.headline1,
                      )
                      
                    ],

                  ),
                  Text("$duration ${AppStrings.minutes}",
                  style: AppTextTheme.inputHint.copyWith(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold
                    ),),

                ],
              ),

              SizedBox(height: 8,),
              Row(
                children: [
                  Text(title,
                  style: AppTextTheme.headline2.copyWith(
                    fontSize: 15
                  ),
                  ),
                  SizedBox(width: 4,),
                  const VerticalDivider(
                 color: AppColors.primaryColor,
                 thickness: 4,
                 width: 20,
                 indent: 5,
                 endIndent: 5,
                 ),
                 SizedBox(width: 4,),
                 Text("$numberOfQuestions ${AppStrings.questions}",
                  style: AppTextTheme.headline2.copyWith(
                    color: AppColors.txGreyColor,
                    fontSize: 15
                  ),
                  ),
                  
                ],
              ),
              SizedBox(height: 8,),
              const Divider(
              color: AppColors.primaryColor,
              thickness: 1,
             height: 20,
             indent: 5,
             endIndent: 5,
             ),
             SizedBox(height: 16,),

             Text(AppStrings.instructions,
             style: AppTextTheme.headline2,
             ),
             SizedBox(height: 8,),
             Text(AppStrings.instructionsDesc,
             style: AppTextTheme.bodyText1,
             ),
             SizedBox(height: 4,),
             Text(AppStrings.instructionsDesc,
             style: AppTextTheme.bodyText1,
             ),

             SizedBox(height: 32,),
             BlocBuilder<SubjectsViewModel, SubjectsState>(
              builder: (context, state) {
                final examDetailsState = state.examDetailsState;
                // Loading
                if (examDetailsState.isLoading) {
                return const Center(
                child: CircularProgressIndicator(
                color: AppColors.primaryColor,
                 ),
                );
               }

               // Error
               if (examDetailsState.errMsg != null) {
              return Center(
              child: Text(examDetailsState.errMsg!),
              );
               }

               final examDetails = examDetailsState.data?.exam ??[];
               return ElevatedButton(
                onPressed: () {
                  //navigate to exam view
                  //TODO: change the exam id
                  // log("======> ${examDetailsState.data}");
                  // final examId = examDetailsState.data!.exam?.id;
                  context.push(AppRoutes.examView, extra: {
                    AppConstants.examIdKey : "6700707030a3c3c1944a9c5d"//examId,
                  });
                },
                 child: Text(AppStrings.start,
                 style: AppTextTheme.buttonText,)
                 );
              },
              )

            ],
          ),
        ),
      ),
      );
  }
}