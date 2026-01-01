import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../../../core/constants/styles.dart';
import '../../../../core/constants/app_icons.dart';
import '../../feed/domain/feed_notifier.dart';
import '../../feed/presentation/image_card.dart';
import '../pin_detail/presentation/pin_detail_screen.dart';

class BoardDetailScreen extends ConsumerStatefulWidget {
  const BoardDetailScreen({super.key});

  @override
  ConsumerState<BoardDetailScreen> createState() => _BoardDetailScreenState();
}

class _BoardDetailScreenState extends ConsumerState<BoardDetailScreen> {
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
      ref.read(feedProvider('board_detail').notifier).loadImages();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedProvider('board_detail'));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            floating: true,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: const Text('Beach travel ideas', style: AppTextStyles.headingMedium),
            centerTitle: true,
            actions: [
              IconButton(icon: const Icon(Icons.tune, color: AppColors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.more_horiz, color: AppColors.white), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildCollaborators(),
                const SizedBox(height: 16),
                _buildCategoryButtons(),
                const SizedBox(height: 24),
                _buildSubBoardsSection(),
                const SizedBox(height: 24),
                _buildPinsHeader(),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(8),
            sliver: SliverMasonryGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childCount: state.items.length,
              itemBuilder: (context, index) {
                final image = state.items[index];
                return ImageCard(
                  image: image,
                  onTap: () {
                     Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => PinDetailScreen(image: image)),
                      );
                  },
                );
              },
            ),
          ),
          if (state.isLoading)
             const SliverToBoxAdapter(
               child: Padding(
                 padding: EdgeInsets.all(16.0),
                 child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
               ),
             ),
        ],
      ),
    );
  }

  Widget _buildCollaborators() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dummy avatars
            for (int i = 0; i < 3; i++)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                child: const CircleAvatar(radius: 16, backgroundColor: Colors.grey),
              ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              child: const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.card,
                child: Icon(Icons.add, color: AppColors.white, size: 20),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 14, color: AppColors.lightGray),
            SizedBox(width: 4),
            Text('Secret board', style: AppTextStyles.caption),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryButtons() {
    final categories = ['Shopping', 'Ideas', 'Organise', 'Notes'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: categories.map((label) => Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.card,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.question_mark, color: AppColors.white), // Placeholder icon
          ),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.caption),
        ],
      )).toList(),
    );
  }

  Widget _buildSubBoardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('Sub-boards', style: AppTextStyles.headingMedium),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 120, // Approximate height for mini board cards
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                width: 100,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        // Mini collage placeholder
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Name', style: AppTextStyles.bodyRegular),
                    const Text('10 pins', style: AppTextStyles.caption),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPinsHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Text('Pins', style: AppTextStyles.headingMedium),
          Spacer(),
          Icon(Icons.tune, color: AppColors.white),
        ],
      ),
    );
  }
}
