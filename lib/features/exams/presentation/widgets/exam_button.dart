import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ExamButton extends StatelessWidget {
  const ExamButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isOutlined = false,
  });

  final String label;
  final VoidCallback? onPressed; // null disables the button
  final bool isOutlined;

  static const Color _blue = AppColors.primaryColor;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    );
    const textStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w600);
    final text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);

    return SizedBox(
      height: 43,
      width: double.infinity,
      child: isOutlined
          ? OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: _blue,
          side: BorderSide(
            color: onPressed == null ? Colors.black12 : _blue,
          ),
          shape: shape,
          textStyle: textStyle,
        ),
        child: text,
      )
          : ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _blue,
          foregroundColor: AppColors.whiteColor,
          elevation: 0,
          shape: shape,
          textStyle: textStyle,
        ),
        child: text,
      ),
    );
  }
}