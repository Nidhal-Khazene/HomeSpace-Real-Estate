import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_cubit.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_state.dart';
import 'package:home_space/features/on_boarding/presentation/views/widgets/counter_selector_row.dart';
import 'package:home_space/features/on_boarding/presentation/views/widgets/custom_property_type_container.dart';

class WhatIsYourBuildingPreferenceView extends StatelessWidget {
  const WhatIsYourBuildingPreferenceView({super.key});

  static const List<String> _propertiesList = [
    "Apartment",
    "House",
    "Villa",
    "House",
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnBoardingCubit>();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "What's your building preference ?",
            style: AppTextStyles.medium24,
          ),
          SizedBox(height: 32.h),
          Text("Property type", style: AppTextStyles.regular16),
          SizedBox(height: 16.h),
          BlocBuilder<OnBoardingCubit, OnBoardingState>(
            buildWhen: (previous, current) =>
                current is OnBoardingPropertyTypeSelected,
            builder: (context, state) {
              final selectedPropertyTypeIndex =
                  state is OnBoardingPropertyTypeSelected
                  ? state.selectedPropertyTypeIndex
                  : cubit.selectedPropertyTypeIndex;
              return SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.start,
                  runAlignment: WrapAlignment.start,
                  spacing: 12.w,
                  runSpacing: 12.h,
                  children: _propertiesList.asMap().entries.map((entry) {
                    final int index = entry.key;
                    final String label = entry.value;
                    final bool isActive = selectedPropertyTypeIndex == index;

                    return GestureDetector(
                      onTap: () => cubit.selectPropertyType(index),
                      child: CustomPropertyTypeContainer(
                        textContent: label,
                        textContentColor: isActive
                            ? AppColors.kWhiteColor
                            : AppColors.kFontSecondaryColor,
                        backgroundColor: isActive
                            ? AppColors.kMediumPrimaryColor
                            : AppColors.kTransparentColor,
                        borderColor: isActive
                            ? AppColors.kMediumPrimaryColor
                            : AppColors.kBorderColor,
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),
          SizedBox(height: 24.h),
          TextField(
            style: AppTextStyles.bodyMedium,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 21.h,
                horizontal: 10.w,
              ),
              suffixIcon: Transform.rotate(
                angle: -math.pi / 2,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColors.kBlackColor,
                  size: 20.r,
                ),
              ),
              hintText: "Property Status",
              hintStyle: AppTextStyles.regular14.copyWith(
                color: AppColors.kFontPrimaryColor,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(
                  color: AppColors.kBorderColor,
                  width: 1.w,
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          BlocBuilder<OnBoardingCubit, OnBoardingState>(
            buildWhen: (previous, current) => current is OnBoardingBedsUpdated,
            builder: (context, state) {
              final bedsCount = state is OnBoardingBedsUpdated
                  ? state.bedsCount
                  : cubit.bedsCount;
              return CounterSelectorRow(
                label: "Beds",
                count: bedsCount,
                onDecrement: cubit.decrementBeds,
                onIncrement: cubit.incrementBeds,
              );
            },
          ),
          SizedBox(height: 24.h),
          BlocBuilder<OnBoardingCubit, OnBoardingState>(
            buildWhen: (previous, current) => current is OnBoardingBathsUpdated,
            builder: (context, state) {
              final bathsCount = state is OnBoardingBathsUpdated
                  ? state.bathsCount
                  : cubit.bathsCount;
              return CounterSelectorRow(
                label: "Baths",
                count: bathsCount,
                onDecrement: cubit.decrementBaths,
                onIncrement: cubit.incrementBaths,
              );
            },
          ),
        ],
      ),
    );
  }
}
