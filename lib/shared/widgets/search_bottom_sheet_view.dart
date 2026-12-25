import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_search_bar.dart';

import 'bottom_sheet_line_header.dart';

class SearchBottomSheetView extends StatefulWidget {
  const SearchBottomSheetView({
    super.key,
    required this.textContent,
    required this.state,
  });

  final String textContent;
  final bool state;

  @override
  State<SearchBottomSheetView> createState() => _SearchBottomSheetViewState();
}

class _SearchBottomSheetViewState extends State<SearchBottomSheetView> {
  List<String> locationsList = [
    "4140 Parker Rd. Allentown, New Mexico 31134",
    "3517 W. Gray St. Utica, Pennsylvania 57867",
    "3891 Ranchview Dr. Richardson, California 62639",
    "2464 Royal Ln. Mesa, New Jersey 45463",
    "8502 Preston Rd. Inglewood, Maine 98380",
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
      child: SizedBox(
        height: 1.sh - 46.h,
        child: Column(
          children: [
            SizedBox(height: 8.h),
            const BottomSheetLineHeader(),
            SizedBox(height: 52.h),
            CustomSearchBar(
              state: widget.state,
              textContent: widget.textContent,
            ),
            SizedBox(height: 24.h),
            Column(
              children: locationsList.map((e) {
                return ListTile(
                  leading: SvgPicture.asset(
                    Assets.assetsImagesIconsLocationIcon,
                    height: 20.r,
                    width: 20.r,
                  ),
                  title: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(e, style: AppTextStyles.regular12),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
