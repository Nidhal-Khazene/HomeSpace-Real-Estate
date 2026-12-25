import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/settings/presentation/views/widgets/custom_asked_question.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_search_bar.dart';

class HelpCenterViewBody extends StatelessWidget {
  const HelpCenterViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(
              title: "Help Center",
              textStyle: AppTextStyles.medium16,
            ),
            SizedBox(height: 16.h),
            const CustomSearchBar(textContent: "Search", state: true),
            SizedBox(height: 40.h),
            Text("Frequently Asked Questions", style: AppTextStyles.medium16),
            SizedBox(height: 16.h),
            const CustomAskedQuestion(
              title: "Can Homespace sell my property",
              subtitle:
                  "Yes, Homespace can definitely help you sell your property. They have a strong network and marketing strategies to attract potential buyers. Their agents will assist you with pricing, staging, marketing, and negotiations to ensure a smooth and successful sale.",
            ),
            SizedBox(height: 12.h),
            const CustomAskedQuestion(
              title: "How does Homespace determine property prices ?",
              subtitle:
                  "Yes, Homespace can definitely help you sell your property. They have a strong network and marketing strategies to attract potential buyers. Their agents will assist you with pricing, staging, marketing, and negotiations to ensure a smooth and successful sale.",
            ),
            SizedBox(height: 12.h),
            const CustomAskedQuestion(
              title: "Can i get a mortgage through Homespace?",
              subtitle:
                  "Yes, Homespace can definitely help you sell your property. They have a strong network and marketing strategies to attract potential buyers. Their agents will assist you with pricing, staging, marketing, and negotiations to ensure a smooth and successful sale.",
            ),
            SizedBox(height: 12.h),
            const CustomAskedQuestion(
              title: "How can Homespace help me buy a home ?",
              subtitle:
                  "Yes, Homespace can definitely help you sell your property. They have a strong network and marketing strategies to attract potential buyers. Their agents will assist you with pricing, staging, marketing, and negotiations to ensure a smooth and successful sale.",
            ),
          ],
        ),
      ),
    );
  }
}
