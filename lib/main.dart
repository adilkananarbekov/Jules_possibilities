import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/styles.dart';
import 'features/navigation/main_wrapper.dart';

void main() {
  runApp(const ProviderScope(child: PinterestCloneApp()));
}

class PinterestCloneApp extends StatelessWidget {
  const PinterestCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pinterest Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        fontFamily: 'Roboto', // Default flutter font, but ideally should match design if specified.
        useMaterial3: true,
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.background,
          selectedItemColor: AppColors.primary, // Wait, spec said icons white?
          // "selected icons use kPrimaryColor, unselected icons are white with 50% opacity"
          // We handled this manually in MainWrapper, but setting defaults is good.
        ),
      ),
      home: const MainWrapper(),
    );
  }
}
