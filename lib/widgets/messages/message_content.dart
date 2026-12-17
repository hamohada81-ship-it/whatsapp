import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_sizes.dart';
import '../../models/message.dart';

class MessageContent extends StatelessWidget {
  const MessageContent({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final imagePath = message.imagePath;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (message.text != null)
          Text(
            message.text!,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: AppSizes.messageFont,
            ),
          ),
        if (imagePath != null) ...[
          const SizedBox(height: AppSizes.small),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.small),
            child: Image.asset(imagePath),
          ),
        ],
      ],
    );
  }
}
