import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_sizes.dart';

class MessageTextField extends StatelessWidget {
  const MessageTextField({super.key});

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.inputRadius),
      borderSide: const BorderSide(color: AppColors.green, width: 1),
    );

    return TextFormField(
      cursorColor: AppColors.green,
      decoration: InputDecoration(
        hintText: 'Type a Message ...',
        hintStyle: const TextStyle(
          color: AppColors.white,
          fontSize: AppSizes.hintFont,
        ),
        prefixIcon: const Icon(Icons.camera_alt_outlined),
        suffixIcon: const Icon(Icons.send_outlined),
        prefixIconColor: AppColors.white,
        suffixIconColor: AppColors.white,
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }
}
