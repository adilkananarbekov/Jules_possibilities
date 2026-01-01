import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinterest_clone/core/constants/styles.dart';
import 'package:pinterest_clone/main_layout.dart';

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
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.kBackgroundColor,
        primaryColor: AppColors.kPrimaryColor,
        // Using standard font for now, would be GoogleFonts.roboto() or similar if added
        fontFamily: 'Roboto',
      ),
      home: const MainLayout(),
    );
  }
}
