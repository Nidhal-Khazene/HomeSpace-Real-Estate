import 'package:flutter/material.dart';
import 'package:home_space/features/chats/presentation/views/widgets/no_message_yet_in_your_inbox_view_body.dart';

class NoMessageYetInYourInboxView extends StatelessWidget {
  const NoMessageYetInYourInboxView({super.key});

  static const String routeName = "no_message_yet_in_your_inbox_view";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: NoMessageYetInYourInboxViewBody());
  }
}
