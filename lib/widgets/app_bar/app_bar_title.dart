import 'package:flutter/material.dart';
import '../../core/app_assets.dart';
import '../../core/app_sizes.dart';

class AppBarTitle extends StatelessWidget {
  const AppBarTitle({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: AppSizes.avatarRadius,
          backgroundImage: AssetImage(AppAssets.profile),
        ),
        const SizedBox(width: AppSizes.small),
        Expanded(
          child: Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: AppSizes.nameFont,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
