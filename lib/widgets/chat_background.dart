import 'package:flutter/material.dart';
import '../core/app_assets.dart';

class ChatBackground extends StatelessWidget {
  const ChatBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            AppAssets.background,
            repeat: ImageRepeat.repeat,
            alignment: Alignment.topLeft,
            scale: 1,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}
