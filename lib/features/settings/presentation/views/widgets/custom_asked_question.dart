import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';

class CustomAskedQuestion extends StatefulWidget {
  const CustomAskedQuestion({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  State<CustomAskedQuestion> createState() => _CustomAskedQuestionState();
}

class _CustomAskedQuestionState extends State<CustomAskedQuestion> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.kBorderColor),
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(widget.title, style: AppTextStyles.regular12),
                ),
                Transform.rotate(
                  angle: -math.pi / 2,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                    child: Icon(Icons.arrow_back_ios_new_rounded, size: 20.r),
                  ),
                ),
              ],
            ),
            Visibility(
              visible: isVisible,
              child: Column(
                children: [
                  SizedBox(height: 24.h),
                  Text(widget.subtitle, style: AppTextStyles.regular12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
