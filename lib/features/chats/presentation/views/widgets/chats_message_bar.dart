import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_add_media.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class ChatsMessageBar extends StatefulWidget {
  const ChatsMessageBar({super.key});

  @override
  State<ChatsMessageBar> createState() => _ChatsMessageBarState();
}

class _ChatsMessageBarState extends State<ChatsMessageBar> {
  bool isAddingMediaActive = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: SizedBox(
                height: 40.h,
                child: CustomTextField(
                  hintStyle: AppTextStyles.regular12.copyWith(
                    color: AppColors.kFontSecondaryColor,
                  ),
                  textContent: "Write Message",
                  borderRadiusValue: 100,
                ),
              ),
            ),
            SizedBox(width: 11.w),
            GestureDetector(
              onTap: () {
                setState(() {
                  isAddingMediaActive = !isAddingMediaActive;
                });
              },
              child: CustomAddMedia(isActive: isAddingMediaActive),
            ),
          ],
        ),
        SizedBox(height: 61.h),
      ],
    );
  }
}
