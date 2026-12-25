import 'package:flutter/material.dart';
import 'package:home_space/features/chats/presentation/views/widgets/chat_room_view_body.dart';

class ChatRoomView extends StatelessWidget {
  const ChatRoomView({super.key});

  static const routeName = "ChatRoomView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: ChatRoomViewBody()));
  }
}
