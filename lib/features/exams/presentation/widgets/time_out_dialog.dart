import 'package:exam_app/core/assets_path/images_path.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// Shown when the exam time ends. It closes only through "View score".
class TimeOutDialog extends StatelessWidget {
  const TimeOutDialog({super.key, required this.onViewScore});

  final VoidCallback onViewScore;

  static Future<void> show(
      BuildContext context, {
        required VoidCallback onViewScore,
      }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TimeOutDialog(onViewScore: onViewScore),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // blocks the Android back button
      child: Dialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ImageIcon(
                    AssetImage(ImagesPath.layer1ImagePath),
                    size: 18,
                  ),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      AppStrings.tryAgainText,
                      style: TextStyle(fontSize: 18, color: AppColors.txRedColor),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    onViewScore();
                  },
                  child: Text(AppStrings.viewScoreText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}