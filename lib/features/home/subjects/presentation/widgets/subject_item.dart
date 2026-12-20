
import 'package:exam_app/core/extensions/media_query_extension.dart';
import 'package:flutter/material.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';

class SubjectItem extends StatelessWidget {
  final String title;
  final String? image;
  final VoidCallback? onTap;

  const SubjectItem({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              children: [
                if (image != null && image!.isNotEmpty)
                  Image.network(
                    image!,
                    width: 40,
                    height: 40,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.menu_book,
                        size: 40,
                        color: AppColors.txGreyColor,
                      );
                    },
                  )
                else
                  const Icon(
                    Icons.menu_book,
                    size: 40,
                    color: AppColors.txGreyColor,
                  ),

                 SizedBox(width: 16),

                Expanded(
                  child: Text(
                    title,
                    style: AppTextTheme.bodyText2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
