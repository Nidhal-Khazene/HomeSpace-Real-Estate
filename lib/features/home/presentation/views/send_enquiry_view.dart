import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/send_enquiry_view_body.dart';

class SendEnquiryView extends StatelessWidget {
  const SendEnquiryView({super.key});

  static const routeName = "sendEnquiry";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: SendEnquiryViewBody()));
  }
}
