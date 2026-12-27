import 'dart:math' as math;

import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';


// Score ring with a legend for correct and incorrect answers.
class ExamScoreRing extends StatelessWidget {
  const ExamScoreRing({
    super.key,
    required this.correct,
    required this.incorrect,
    this.size = 124,
  });

  final int correct;
  final int incorrect;
  final double size;

  @override
  Widget build(BuildContext context) {
    final total = correct + incorrect;
    final ratio = total == 0 ? 0.0 : correct / total;

    return Row(
      children: [
        Semantics(
          label: '$correct ${AppStrings.correct}, $incorrect ${AppStrings.incorrect}',
          child: SizedBox.square(
            dimension: size,
            child: CustomPaint(
              painter: _ScoreRingPainter(correct: correct, incorrect: incorrect),
              child: Center(
                child: Text(
                  '${(ratio * 100).round()}%',
                  style: const TextStyle(fontSize: 20, color: AppColors.primaryColor),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LegendRow(AppStrings.correct, correct, AppColors.primaryColor),
              const SizedBox(height: 8),

                  _LegendRow(AppStrings.incorrect, incorrect, AppColors.txRedColor),

            ],
          ),
        ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow(this.label, this.count, this.color);

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(color: color, fontWeight: FontWeight.w500);

    return Row(
      children: [
        Text(label, style: style.copyWith(fontSize: 16)),
        const SizedBox(width: 30),
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
          child: Text('$count', style: style.copyWith(fontSize: 12)),
        ),

      ],
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({required this.correct, required this.incorrect});

  final int correct;
  final int incorrect;

  static const _stroke = 6.0;
  static const _gap = 0.044; // fraction of the circle, includes round caps

  @override
  void paint(Canvas canvas, Size size) {
    final total = correct + incorrect;
    if (total == 0) return;

    final rect = (Offset.zero & size).deflate(4);
    final ratio = correct / total;
    final gap = correct > 0 && incorrect > 0 ? _gap : 0.0;

    void arc(double start, double share, Color color) {
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        rect,
        -math.pi / 2 + (start + gap / 2) * 2 * math.pi, // 0 is at the top
        math.max(share - gap, 0.0001) * 2 * math.pi,
        false,
        paint,
      );
    }

    if (correct > 0) arc(0, ratio, AppColors.primaryColor);
    if (incorrect > 0) arc(ratio, 1 - ratio, AppColors.txRedColor);
  }

  @override
  bool shouldRepaint(_ScoreRingPainter old) =>
      old.correct != correct || old.incorrect != incorrect;
}