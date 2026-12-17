// Written by Claude (AI)
import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/chat_screen.dart';

void main() => runApp(const WhatsAppUi());

class WhatsAppUi extends StatelessWidget {
  const WhatsAppUi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const ChatScreen(),
    );
  }
}
