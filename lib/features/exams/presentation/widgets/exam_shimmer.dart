import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

// Loading placeholder with the same layout as the exam screen.
//note: can use _Box in any shimmer
class ExamShimmer extends StatelessWidget {
  const ExamShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Shimmer.fromColors(
          baseColor: AppColors.txWhiteColor,
          highlightColor: AppColors.txGreyColor,
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header: title and timer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_Box(width: 80), _Box(width: 70)],
                ),
                SizedBox(height: 32),
                // Question number and progress line
                Center(child: _Box(width: 100, height: 12)),
                SizedBox(height: 8),
                _Box(height: 3),
                SizedBox(height: 22),
                Expanded(
                  child: SingleChildScrollView(
                    physics: NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Box(width: 260),
                        SizedBox(height: 8),
                        _Box(width: 100),
                        SizedBox(height: 20),
                        // Answer options
                        _Box(width: double.infinity, height: 46),
                        SizedBox(height: 14),
                        _Box(width: double.infinity, height: 46),
                        SizedBox(height: 14),
                        _Box(width: double.infinity, height: 46),
                        SizedBox(height: 14),
                        _Box(width: double.infinity, height: 46),
                      ],
                    ),
                  ),
                ),
                // Back and Next
                Row(
                  children: [
                    Expanded(child: _Box(height: 43)),
                    SizedBox(width: 14),
                    Expanded(child: _Box(height: 43)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({this.width, this.height = 18});

  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}