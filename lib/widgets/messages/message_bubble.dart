import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_sizes.dart';
import '../../models/message.dart';
import 'message_content.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final Message message;

  static const _radius = Radius.circular(AppSizes.bubbleRadius);

  @override
  Widget build(BuildContext context) {
    final isIncoming = message.isIncoming;

    return Align(
      alignment: isIncoming ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth:
              MediaQuery.sizeOf(context).width * AppSizes.bubbleWidthFactor,
        ),
        padding: const EdgeInsets.all(AppSizes.medium),
        decoration: BoxDecoration(
          color: isIncoming ? AppColors.green : AppColors.gray,
          borderRadius: BorderRadius.only(
            topLeft: isIncoming ? Radius.zero : _radius,
            topRight: isIncoming ? _radius : Radius.zero,
            bottomLeft: _radius,
            bottomRight: _radius,
          ),
        ),
        child: MessageContent(message: message),
      ),
    );
  }
}
