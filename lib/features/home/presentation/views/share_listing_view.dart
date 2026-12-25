import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/share_listing_view_body.dart';

class ShareListingView extends StatelessWidget {
  const ShareListingView({super.key});

  static const routeName = "ShareListingView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: ShareListingViewBody()));
  }
}
