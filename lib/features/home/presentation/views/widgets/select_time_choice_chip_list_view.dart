import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

import '../../../../../core/utils/app_colors.dart';

class SelectTimeChoiceChipListView extends StatefulWidget {
  const SelectTimeChoiceChipListView({super.key});

  @override
  State<SelectTimeChoiceChipListView> createState() =>
      _SelectTimeChoiceChipListViewState();
}

class _SelectTimeChoiceChipListViewState
    extends State<SelectTimeChoiceChipListView> {
  int _selectedIndex = 0;

  final List<String> categories = [
    "11:00AM",
    "1:00PM",
    "3:00PM",
    "5:00AM",
    "15:00PM",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          final bool isSelected = _selectedIndex == index;

          return ChoiceChip(
            padding: EdgeInsets.symmetric(vertical: 10.5.h, horizontal: 42.5.w),
            pressElevation: 0,
            elevation: 0,
            showCheckmark: false,
            label: Text(categories[index]),
            selected: isSelected,
            onSelected: (_) {
              setState(() {
                _selectedIndex = index;
              });
            },
            backgroundColor: AppColors.kTransparentColor,
            selectedColor: AppColors.kMediumPrimaryColor,
            labelStyle: AppTextStyles.regular12.copyWith(
              color: isSelected
                  ? AppColors.kWhiteColor
                  : AppColors.kMediumPrimaryColor,
            ),
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: AppColors.kMediumPrimaryColor),
              borderRadius: BorderRadius.circular(33.r),
            ),
          );
        },
      ),
    );
  }
}
