import 'package:flutter/material.dart';
import '../data/dummy_messages.dart';
import '../widgets/app_bar/chat_app_bar.dart';
import '../widgets/chat_background.dart';
import '../widgets/input_bar/message_input_bar.dart';
import '../widgets/messages/messages_list.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: ChatAppBar(name: 'John Safwat'),
      body: ChatBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(child: MessagesList(messages: dummyMessages)),
              MessageInputBar(),
            ],
          ),
        ),
      ),
    );
  }
}
