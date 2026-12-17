import 'package:flutter/material.dart';
import 'app_bar_actions.dart';
import 'app_bar_title.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key, required this.name});

  final String name;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      leading: IconButton(
        onPressed: () => Navigator.maybePop(context),
        icon: const Icon(Icons.arrow_back_ios_new),
      ),
      title: AppBarTitle(name: name),
      actions: const [AppBarActions()],
    );
  }
}
