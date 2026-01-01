import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../../../core/constants/styles.dart';
import '../../../../data/models/pixabay_image.dart';
import '../../feed/domain/feed_notifier.dart';
import '../../feed/presentation/image_card.dart';

class PinDetailScreen extends ConsumerStatefulWidget {
  final PixabayImage image;

  const PinDetailScreen({super.key, required this.image});

  @override
  ConsumerState<PinDetailScreen> createState() => _PinDetailScreenState();
}

class _PinDetailScreenState extends ConsumerState<PinDetailScreen> {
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
      ref.read(feedProvider('pin_detail').notifier).loadImages();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedProvider('pin_detail'));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: widget.image.webformatURL,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black45
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: AppColors.white),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                        Container(
                           decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black45
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.more_horiz, color: AppColors.white),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.white,
                        child: Icon(Icons.star, color: AppColors.primary), // Logo placeholder
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Sponsored by Brand', style: AppTextStyles.bodyRegular),
                          Text('Brand tag', style: AppTextStyles.caption),
                        ],
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.check_circle, color: AppColors.secondaryRed, size: 16),
                      const Spacer(),
                      _buildActionButton(Icons.push_pin, 'Save'),
                      const SizedBox(width: 8),
                      _buildActionButton(Icons.share, 'Share'),
                      const SizedBox(width: 8),
                      _buildActionButton(Icons.more_horiz, 'More'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Similar pins', style: AppTextStyles.headingMedium),
                  const SizedBox(height: 16),
                ],
              ),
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
                return ImageCard(
                  image: state.items[index],
                   onTap: () {
                     // Navigate to another pin?
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => PinDetailScreen(image: state.items[index])),
                      );
                   }
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Center(
                child: ElevatedButton(
                  onPressed: () => ref.read(feedProvider('pin_detail').notifier).loadImages(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: const Text('Load more', style: AppTextStyles.bodyRegular),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        color: AppColors.card,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.white, size: 24),
    );
  }
}
