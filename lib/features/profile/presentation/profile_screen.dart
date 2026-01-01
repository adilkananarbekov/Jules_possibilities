import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/constants/styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Center(
        child: Text(
          'Profile',
          style: AppTextStyles.headingMedium,
        ),
      ),
    );
  }
}
