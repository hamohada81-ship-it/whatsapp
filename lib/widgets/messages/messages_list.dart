import 'package:flutter/material.dart';
import '../../core/app_sizes.dart';
import '../../models/message.dart';
import 'message_bubble.dart';

class MessagesList extends StatelessWidget {
  const MessagesList({super.key, required this.messages});

  final List<Message> messages;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSizes.screenPadding),
      itemCount: messages.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSizes.medium),
      itemBuilder: (_, index) => MessageBubble(message: messages[index]),
    );
  }
}
