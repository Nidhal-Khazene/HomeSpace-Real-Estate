import 'package:flutter/material.dart';
import 'package:home_space/features/chats/presentation/views/widgets/chats_view_body.dart';
import 'package:home_space/shared/constants.dart';

class ChatsView extends StatelessWidget {
  const ChatsView({super.key});

  static const routeName = "ChatsView";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(padding: kPrimaryScreenPadding, child: const ChatsViewBody()),
      ),
    );
  }
}
