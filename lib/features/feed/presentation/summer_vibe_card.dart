import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/constants/app_icons.dart';
import 'package:pinterest_clone/core/constants/styles.dart';

class SummerVibeCard extends StatelessWidget {
  const SummerVibeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.kPrimaryColor,
        borderRadius: BorderRadius.circular(AppRadius.kRadius12),
      ),
      padding: const EdgeInsets.all(AppSpacing.kPadding12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Summer vibe\ninspiration',
            textAlign: TextAlign.center,
            style: AppTextStyles.headingMedium,
          ),
          const SizedBox(height: AppSpacing.kPadding12),
          Transform.rotate(
            angle: 0.785398, // 45 degrees in radians
            child: const Icon(AppIcons.home, color: Colors.white, size: 32), // Placeholder arrow
            // Use arrow_upward if available in Cupertino or fallback
          ),
        ],
      ),
    );
  }
}
