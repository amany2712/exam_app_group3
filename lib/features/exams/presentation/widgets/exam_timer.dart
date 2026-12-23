import 'package:exam_app/core/assets_path/images_path.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/countdown_timer_controller.dart';
import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';

// Countdown shown as mm.ss
class ExamTimer extends StatefulWidget {
  const ExamTimer({super.key, required this.duration, this.onFinished});

  final Duration duration; // read once, when the timer first appears
  final VoidCallback? onFinished;

  @override
  State<ExamTimer> createState() => _ExamTimerState();
}

class _ExamTimerState extends State<ExamTimer> {
  late final CountdownTimerController _controller;

  @override
  void initState() {
    super.initState();
    // Created once, so rebuilding the screen does not restart the countdown.
    _controller = CountdownTimerController(
      endTime: DateTime.now().add(widget.duration).millisecondsSinceEpoch,
      onEnd: () => widget.onFinished?.call(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _format(CurrentRemainingTime? time) {
    final minutes = (time?.days ?? 0) * 1440 +
        (time?.hours ?? 0) * 60 +
        (time?.min ?? 0);
    final seconds = time?.sec ?? 0;
    return '${minutes.toString().padLeft(2, '0')}.'
        '${seconds.toString().padLeft(2, '0')}';
  }

  // True once half of the duration (or less) remains.
  bool _isHalfTime(CurrentRemainingTime? time) {
    final remaining = Duration(
      days: time?.days ?? 0,
      hours: time?.hours ?? 0,
      minutes: time?.min ?? 0,
      seconds: time?.sec ?? 0,
    );
    return remaining.inSeconds * 2 <= widget.duration.inSeconds;
  }

  @override
  Widget build(BuildContext context) {
    return CountdownTimer(
      controller: _controller,
      widgetBuilder: (_, CurrentRemainingTime? time) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          //const Text('⏰', style: TextStyle(fontSize: 18)),
          ImageIcon(
            AssetImage(ImagesPath.alarmIconPath),
            size: 18,
          ),
          const SizedBox(width: 6),
          Text(
            _format(time),
            style: TextStyle(
              fontSize: 18,
              color: _isHalfTime(time)
                  ? AppColors.txRedColor
                  : AppColors.timeGreenColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}