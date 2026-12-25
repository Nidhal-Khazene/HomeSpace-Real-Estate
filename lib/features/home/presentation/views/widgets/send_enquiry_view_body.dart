import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/presentation/views/send_enquiry_success_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_personal_list_tile.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class SendEnquiryViewBody extends StatelessWidget {
  const SendEnquiryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const CustomAppBar(title: "Send a Message"),
            SizedBox(height: 32.h),
            const ListingCardDetailsPersonalListTile(),
            SizedBox(height: 32.h),
            const CustomTextField(textContent: "Your Name"),
            SizedBox(height: 8.h),
            const CustomTextField(textContent: "Your Message", maxLines: 7),
            SizedBox(height: 32.h),
            CustomButton(
              onTap: () {
                Navigator.pushNamed(context, SendEnquirySuccessView.routeName);
              },
              textContent: "Send Enquiry",
            ),
          ],
        ),
      ),
    );
  }
}
