import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_cubit.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_state.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';

class WhatAreYouLookingForView extends StatelessWidget {
  const WhatAreYouLookingForView({super.key});

  static const List<String> _optionsList = ["Buy", "Rent"];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("What are you looking for ?", style: AppTextStyles.medium24),
        SizedBox(height: 12.h),
        Text(
          "We’ll start with these listings, you can change them later.",
          style: AppTextStyles.regular12.copyWith(
            color: AppColors.kFontSecondaryColor,
          ),
        ),
        SizedBox(height: 51.h),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: (55 - kHorizontalPadding).w,
          ),
          child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
            buildWhen: (previous, current) =>
                current is OnBoardingOptionSelected,
            builder: (context, state) {
              final selectedOptionIndex = state is OnBoardingOptionSelected
                  ? state.selectedOptionIndex
                  : context.read<OnBoardingCubit>().selectedOptionIndex;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _optionsList.asMap().entries.map((entry) {
                  final int index = entry.key;
                  final String label = entry.value;
                  final bool isActive = selectedOptionIndex == index;
                  return CustomOvalContainer(
                    onTap: () {
                      context.read<OnBoardingCubit>().selectOption(index);
                    },
                    textContent: label,
                    textContentColor: !isActive
                        ? AppColors.kMediumPrimaryColor
                        : null,
                    backgroundColor: !isActive
                        ? AppColors.kTransparentColor
                        : null,
                  );
                }).toList(),
              );
            },
          ),
        ),
      ],
    );
  }
}
