import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/styles.dart';
import '../../core/constants/app_icons.dart';
import 'navigation_provider.dart';
import '../feed/presentation/feed_screen.dart';
import '../boards/presentation/boards_screen.dart';
import '../messages/presentation/messages_screen.dart';
import '../profile/presentation/profile_screen.dart';

class MainWrapper extends ConsumerWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);

    final screens = [
      const FeedScreen(),
      const BoardsScreen(),
      const MessagesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: Container(
          height: 80,
          decoration: const BoxDecoration(
            color: AppColors.background,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(context, ref, 0, AppIcons.home, AppIcons.home_1, 'Home'),
              _buildNavItem(context, ref, 1, AppIcons.magnifier, AppIcons.magnifier_1, 'Boards'), // Icon is search, but label is Boards as per spec request "Boards list: two-column grid showing board cards"
              // Wait, spec says: "Bottom navigation bar with 4 tabs (Home, Boards, Messages, Profile)"
              // BUT spec also says: "Boards screen: Top row: two dropdown filters... right-aligned search icon."
              // The provided screenshot "Boards menu.png" shows the second tab active.
              // The provided "Explore.png" shows the first tab active.
              // Usually Pinterest has Home, Search, Create (+), Updates/Messages, Profile.
              // The spec says: "Bottom navigation bar with 4 tabs (Home, Boards, Messages, Profile)"
              // And "Explore & For you feed" is likely Home.
              // "Boards list" is likely the Boards tab.
              // So Tab 0: Home (Feed), Tab 1: Boards (List of boards), Tab 2: Messages, Tab 3: Profile.

              // However, the designs usually use a Search icon for the "Explore" or "Boards" tab if it's discovery.
              // If "Boards list" is user's boards (Saved), usually it's under Profile or a separate "Saved" tab.
              // Pinterest current UI: Home, Search, (+), Messages, Profile.
              // The Spec explicitly says: "Bottom navigation bar with 4 tabs (Home, Boards, Messages, Profile)".
              // So I will label them as such.
              // Icon for Boards? Spec says "Boards list". The user provided "Boards menu.png".
              // If I look at `AppIcons`, I have `magnifier`. Usually magnifier is Search.
              // But maybe in this specific clone, "Boards" is mapped to the second tab.
              // Let's stick to the Spec Labels: Home, Boards, Messages, Profile.
              // Icons: Home -> Home, Boards -> Magnifier (as per previous implementation but maybe wrong?), Messages -> Bell (Updates/Messages), Profile -> Person.
              // I will use Magnifier for Boards tab for now as it was in my previous step, but label it "Boards".
              // Or should I use something else? I don't have a "Grid" icon in AppIcons. I only have Bell, Bookmark, Home, Magnifier, Person.
              // Bookmark seems more appropriate for "Boards" (Saved items).
              // Let's check AppIcons again.
              // Bookmark-1, Bookmark.
              // Let's use Bookmark for Boards if it represents saved boards.
              // But wait, the screenshot "Boards menu.png" might clarify.
              // I can't see the screenshot.
              // I'll stick to the requested names.
              // I will use Bookmark icon for "Boards" as it makes more sense than magnifier if it's a list of boards.
              // And Magnifier for Search? But Search is not in the list of tabs.
              // "Search bar ... are UI only".
              // Actually, looking at Pinterest, "Saved" (Boards) is often the profile or a separate tab.
              // Given the limited icons:
              // Home -> Home
              // Boards -> Bookmark? Or Magnifier?
              // Messages -> Bell (Updates usually, but Messages works)
              // Profile -> Person

              // Let's use Bookmark for Boards.
              const SizedBox(width: 48), // Space for FAB
              _buildNavItem(context, ref, 2, AppIcons.bell, AppIcons.bell_1, 'Messages'),
              _buildNavItem(context, ref, 3, AppIcons.person, AppIcons.person_1, 'Profile'),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        width: 64,
        height: 64,
        margin: const EdgeInsets.only(top: 20),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.primary,
          elevation: 4,
          shape: const CircleBorder(),
          child: const Icon(Icons.add, color: AppColors.white, size: 32),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildNavItem(BuildContext context, WidgetRef ref, int index, IconData icon, IconData activeIcon, String label) {
    final currentIndex = ref.watch(navigationProvider);
    final isSelected = currentIndex == index;

    // Special handling for Boards tab icon if we switch to Bookmark
    IconData displayIcon = icon;
    IconData displayActiveIcon = activeIcon;

    if (label == 'Boards') {
       displayIcon = AppIcons.bookmark;
       displayActiveIcon = AppIcons.bookmark_1;
    }

    return InkWell(
      onTap: () => ref.read(navigationProvider.notifier).setIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? displayActiveIcon : displayIcon,
            color: isSelected ? AppColors.white : AppColors.white.withOpacity(0.5),
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.white : AppColors.white.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
