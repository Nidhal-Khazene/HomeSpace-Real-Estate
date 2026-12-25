import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/send_enquiry_success_view_body.dart';

class SendEnquirySuccessView extends StatelessWidget {
  const SendEnquirySuccessView({super.key});

  static const routeName = "sendEnquirySuccessView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: SendEnquirySuccessViewBody()));
  }
}
