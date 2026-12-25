import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/home/presentation/views/schedule_tour_view.dart';
import 'package:home_space/features/home/presentation/views/share_listing_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/bottom_sheet_line_header.dart';

import 'listing_card_details_bottom_sheet_list_tile.dart';

class MoreActionsBottomSheet extends StatelessWidget {
  const MoreActionsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.5.sh,
      width: 1.sw,
      child: Padding(
        padding: kPrimaryScreenPadding,
        child: Column(
          children: [
            SizedBox(height: 12.h),
            const BottomSheetLineHeader(),
            SizedBox(height: 32.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("More Actions", style: AppTextStyles.medium16),
            ),
            SizedBox(height: 24.h),
            ListingCardDetailsCustomBottomSheetListTile(
              onTap: () {
                Navigator.pushNamed(context, ScheduleTourView.routeName);
              },
              title: "Schedule tour",
            ),
            SizedBox(height: 12.h),
            ListingCardDetailsCustomBottomSheetListTile(
              onTap: () {
                Navigator.pushNamed(context, ShareListingView.routeName);
              },
              title: "Share listing",
            ),
          ],
        ),
      ),
    );
  }
}
