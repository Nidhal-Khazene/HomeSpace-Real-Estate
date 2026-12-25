import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/home/presentation/views/widgets/select_time_choice_chip_list_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_calendar.dart';

class DateTimeSelectionViewBody extends StatelessWidget {
  const DateTimeSelectionViewBody({
    super.key,
    required this.title,
    required this.buttonText,
  });

  final String title;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(
              title: title,
              widthFromBackButton: 77,
              textStyle: AppTextStyles.medium16,
            ),
            SizedBox(height: 32.h),
            Text("Select date", style: AppTextStyles.medium16),
            SizedBox(height: 16.h),
            const CustomCalendar(),
            SizedBox(height: 48.h),
            Text("Select Time", style: AppTextStyles.medium16),
            SizedBox(height: 24.h),
            const SelectTimeChoiceChipListView(),
            SizedBox(height: 134.h),
            CustomButton(textContent: buttonText),
          ],
        ),
      ),
    );
  }
}
