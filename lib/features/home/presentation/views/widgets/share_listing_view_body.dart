import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/date_time_selection_view_body.dart';

class ShareListingViewBody extends StatelessWidget {
  const ShareListingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const DateTimeSelectionViewBody(
      title: "Share Listing",
      buttonText: "Share",
    );
  }
}
