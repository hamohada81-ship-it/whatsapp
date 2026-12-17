import 'package:flutter/material.dart';
import '../../core/app_sizes.dart';
import 'message_text_field.dart';
import 'mic_button.dart';

class MessageInputBar extends StatelessWidget {
  const MessageInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.screenPadding,
        AppSizes.small,
        AppSizes.screenPadding,
        AppSizes.medium,
      ),
      child: Row(
        children: [
          Expanded(child: MessageTextField()),
          SizedBox(width: AppSizes.small),
          MicButton(),
        ],
      ),
    );
  }
}
