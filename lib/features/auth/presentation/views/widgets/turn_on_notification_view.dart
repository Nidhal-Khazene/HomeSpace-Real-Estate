import 'package:flutter/material.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/core/utils/colors.dart';
import 'package:home_space/core/utils/styles.dart';
import 'package:home_space/shared/widgets/custom_bottom_navigation_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class TurnOnNotification extends StatelessWidget {
  const TurnOnNotification({super.key});

  static const String routeName = "TurnOnNotification";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),
              SizedBox(
                width: 278,
                child: Text(
                  "Turn on notifications ? ",
                  style: AppTextStyles.medium32,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "Don’t miss important update and account activity",
                style: AppTextStyles.regular12.copyWith(
                  color: AppColors.kFontSecondaryColor,
                ),
              ),
              const SizedBox(height: 112),
              CustomButton(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    CustomBottomNavigationBar.routeName,
                  );
                },
                textContent: "Yes Notify",
              ),
              const SizedBox(height: 16),
              CustomButton(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    CustomBottomNavigationBar.routeName,
                  );
                },
                borderColor: AppColors.kPrimaryColor,
                textContentColor: AppColors.kPrimaryColor,
                textContent: "Skip",
                backgroundColor: AppColors.kTransparentColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
