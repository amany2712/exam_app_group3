import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ExamsItem extends StatelessWidget {
  final String subjectImage;
  final VoidCallback? onTap;
  final String title;
  final int? numberOfQuestions;
  final int? duration;

 const ExamsItem({
  super.key,
  required this.subjectImage,
  required this.onTap,
  required this.title,
  required this.numberOfQuestions,
  required this.duration,
});

  @override
  Widget build(BuildContext context) {
    return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                BoxShadow(
                color: AppColors.txBlackColor.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 2),
               ),
               ],
               ),
                child:Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(12),
                   child: Padding(
                   padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                   vertical: 12,
                    ),
                    child:  Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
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
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                        style: AppTextTheme.bodyText2,
                        ),
                        Text("$numberOfQuestions ${AppStrings.questions}",
                        style: AppTextTheme.inputHint,
                        ),
                        
                      ],
                    ),
                        ],
                      ),

                    Text("$duration  ${AppStrings.minutes}",
                    style: AppTextTheme.inputHint.copyWith(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold
                    ),
                    )
                    
                    ],
                  ),
                ),
                  ),
                )
              )
              );
  }
}