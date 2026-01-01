import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../../../core/constants/styles.dart';
import '../../domain/feed_notifier.dart';
import '../../domain/feed_state.dart';
import '../pin_detail/presentation/pin_detail_screen.dart';
import 'image_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        toolbarHeight: 0, // Hide default toolbar, we use custom tab bar in body or bottom of appbar
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            alignment: Alignment.center,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.white,
              ),
              labelColor: AppColors.background,
              unselectedLabelColor: AppColors.white,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
              indicatorSize: TabBarIndicatorSize.label,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              tabs: const [
                Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Explore'),
                  ),
                ),
                Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('For you'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _FeedContent(key: PageStorageKey('explore')),
          _FeedContent(key: PageStorageKey('foryou')),
        ],
      ),
    );
  }
}

class _FeedContent extends ConsumerStatefulWidget {
  const _FeedContent({super.key});

  @override
  ConsumerState<_FeedContent> createState() => _FeedContentState();
}

class _FeedContentState extends ConsumerState<_FeedContent> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      ref.read(feedProvider('home').notifier).loadImages();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedProvider('home'));

    if (state.items.isEmpty && state.isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }

    if (state.errorMessage != null && state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(state.errorMessage!, style: const TextStyle(color: AppColors.white)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(feedProvider('home').notifier).refresh(),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return MasonryGridView.count(
      controller: _scrollController,
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      padding: const EdgeInsets.all(8),
      itemCount: state.items.length + (state.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < state.items.length) {
          final image = state.items[index];
          // Insert CTA card logic could go here, e.g. at index 5
          if (index == 5) {
             return Column(
               children: [
                 Container(
                   decoration: BoxDecoration(
                     color: AppColors.primary,
                     borderRadius: BorderRadius.circular(AppSizes.imageRadius),
                   ),
                   height: 300,
                   padding: const EdgeInsets.all(AppSizes.padding16),
                   child: const Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text(
                         'Summer vibe inspiration',
                         style: AppTextStyles.headingLarge,
                         textAlign: TextAlign.center,
                       ),
                       SizedBox(height: 16),
                       Icon(Icons.arrow_forward, color: AppColors.white, size: 32),
                     ],
                   ),
                 ),
                 const SizedBox(height: 12),
                 ImageCard(
                   image: image,
                   onTap: () {
                     Navigator.of(context).push(
                       MaterialPageRoute(builder: (_) => PinDetailScreen(image: image)),
                     );
                   },
                 ),
               ],
             );
          }
          return ImageCard(
            image: image,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => PinDetailScreen(image: image)),
              );
            },
          );
        } else {
          return const Center(child: Padding(
            padding: EdgeInsets.all(16.0),
            child: CircularProgressIndicator(color: AppColors.primary),
          ));
        }
      },
    );
  }
}
