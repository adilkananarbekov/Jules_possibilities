import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinterest_clone/core/constants/app_icons.dart';
import 'package:pinterest_clone/core/constants/styles.dart';
import 'package:pinterest_clone/features/boards/presentation/boards_screen.dart';
import 'package:pinterest_clone/features/feed/presentation/feed_screen.dart';
import 'package:pinterest_clone/features/messages/presentation/messages_screen.dart';
import 'package:pinterest_clone/features/navigation/navigation_provider.dart';
import 'package:pinterest_clone/features/profile/presentation/profile_screen.dart';

class MainLayout extends ConsumerWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavIndexProvider);

    final screens = const [
      FeedScreen(),
      BoardsScreen(),
      MessagesScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      // Screens
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      // Floating Action Button
      floatingActionButton: Container(
        height: 64,
        width: 64,
        margin: const EdgeInsets.only(bottom: 10), // Adjust to float properly
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.kPrimaryColor,
          shape: const CircleBorder(),
          elevation: 4,
          child: const Icon(AppIcons.add, color: AppColors.kWhite, size: 32),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        height: 80, // Explicit height from spec
        decoration: const BoxDecoration(
          color: AppColors.kBackgroundColor,
          border: Border(top: BorderSide(color: AppColors.kCardColor, width: 0.5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(ref, index: 0, icon: AppIcons.home, label: 'Home', isActive: currentIndex == 0),
            _buildNavItem(ref, index: 1, icon: AppIcons.search, label: 'Boards', isActive: currentIndex == 1),
            // Spacer for FAB
            const SizedBox(width: 48),
            _buildNavItem(ref, index: 2, icon: AppIcons.message, label: 'Messages', isActive: currentIndex == 2),
            _buildNavItem(ref, index: 3, icon: AppIcons.profile, label: 'Profile', isActive: currentIndex == 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(WidgetRef ref, {required int index, required IconData icon, required String label, required bool isActive}) {
    return GestureDetector(
      onTap: () => ref.read(bottomNavIndexProvider.notifier).state = index,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 28,
            color: isActive ? AppColors.kPrimaryColor : AppColors.kWhite.withOpacity(0.5),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.navLabel.copyWith(
              color: isActive ? AppColors.kPrimaryColor : AppColors.kWhite.withOpacity(0.5),
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
