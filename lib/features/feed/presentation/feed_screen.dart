import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pinterest_clone/core/constants/styles.dart';
import 'package:pinterest_clone/features/feed/domain/feed_provider.dart';
import 'package:pinterest_clone/features/feed/presentation/image_card.dart';
import 'package:pinterest_clone/features/feed/presentation/summer_vibe_card.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Infinite Scroll Listener
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
       ref.read(feedProvider.notifier).loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final feedState = ref.watch(feedProvider);

    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.kBackgroundColor,
        elevation: 0,
        title: TabBar(
          controller: _tabController,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.kRadius32),
            color: AppColors.kWhite,
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: AppColors.kBackgroundColor,
          unselectedLabelColor: AppColors.kWhite,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Explore'),
            Tab(text: 'For you'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
           // Explore Tab (Just a placeholder or same feed for now)
           _buildFeed(feedState),
           // For You Tab
           _buildFeed(feedState),
        ],
      ),
    );
  }

  Widget _buildFeed(feedState) {
    if (feedState.items.isEmpty && feedState.isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.kPrimaryColor));
    }

    if (feedState.errorMessage != null && feedState.items.isEmpty) {
      return Center(child: Text(feedState.errorMessage!, style: const TextStyle(color: Colors.white)));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.kPadding16),
      child: MasonryGridView.count(
        controller: _scrollController,
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.kPadding20,
        crossAxisSpacing: AppSpacing.kCardSpacing,
        itemCount: feedState.items.length + (feedState.isLoading ? 1 : 0) + 1, // +1 for Summer Vibe Card
        itemBuilder: (context, index) {
          // Insert Summer Vibe Card at specific index (e.g., index 2)
          if (index == 2) {
            return const AspectRatio(
              aspectRatio: 0.7, // Match typical image aspect
              child: SummerVibeCard(),
            );
          }

          int itemIndex = index;
          if (index > 2) itemIndex = index - 1; // Adjust index because of the injected card

          if (itemIndex >= feedState.items.length) {
            // Loading indicator at bottom
            if (feedState.isLoading) {
               return const Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(child: CircularProgressIndicator(color: AppColors.kPrimaryColor)),
              );
            }
            return const SizedBox.shrink();
          }

          final image = feedState.items[itemIndex];
          return ImageCard(image: image);
        },
      ),
    );
  }
}
