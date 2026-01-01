import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/constants/styles.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Center(
        child: Text(
          'Messages',
          style: AppTextStyles.headingMedium,
        ),
      ),
    );
  }
}
