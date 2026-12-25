import 'package:flutter/material.dart';
import 'package:home_space/features/settings/presentation/views/widgets/contact_support_view_body.dart';

class ContactSupportView extends StatelessWidget {
  const ContactSupportView({super.key});

  static const routeName = "ContactSupportView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: ContactSupportViewBody()));
  }
}
