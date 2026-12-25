import 'package:flutter/material.dart';
import 'package:dhalai_counter/core/constants/app_colors.dart';
import 'package:dhalai_counter/core/constants/app_strings.dart';

class StartCountingButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;

  const StartCountingButton({
    super.key,
    required this.enabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: FilledButton.icon(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.successGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: const Icon(Icons.play_arrow_rounded, size: 28),
        label: const Text(
          AppStrings.startCounting,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}