import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pinterest_clone/core/constants/app_icons.dart';
import 'package:pinterest_clone/core/constants/styles.dart';
import 'package:pinterest_clone/data/models/pixabay_image.dart';
import 'package:pinterest_clone/features/feed/presentation/image_card.dart';

class PinDetailScreen extends StatelessWidget {
  final PixabayImage image;
  final List<PixabayImage> relatedImages; // In real app, fetch related

  const PinDetailScreen({
    super.key,
    required this.image,
    required this.relatedImages,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App Bar Row
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(AppIcons.back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    IconButton(
                      icon: const Icon(AppIcons.more, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),

            // Hero Image
            SliverToBoxAdapter(
              child: Container(
                constraints: const BoxConstraints(minHeight: 300),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.kRadius32),
                    topRight: Radius.circular(AppRadius.kRadius32),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: CachedNetworkImage(
                  imageUrl: image.webformatURL,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Actions Row
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.kPadding16),
                child: Row(
                  children: [
                    // User Avatar / Sponsor
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.kLightGray,
                      child: Text(image.user[0].toUpperCase()),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        image.user,
                        style: AppTextStyles.bodyRegular.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    // Buttons
                    _buildActionButton('Save', AppColors.kPrimaryColor, Colors.white),
                    const SizedBox(width: 8),
                    _buildActionButton('Share', AppColors.kCardColor, Colors.white),
                  ],
                ),
              ),
            ),

            // Title
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(image.title, style: AppTextStyles.headingLarge),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 32)),

            // Similar Pins Header
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text('Similar pins', style: AppTextStyles.headingMedium),
              ),
            ),

            // Related Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              sliver: SliverMasonryGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.kPadding20,
                crossAxisSpacing: AppSpacing.kCardSpacing,
                childCount: relatedImages.length,
                itemBuilder: (context, index) {
                  return ImageCard(image: relatedImages[index]);
                },
              ),
            ),

            // Load More Button
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 32.0),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                    decoration: BoxDecoration(
                      color: AppColors.kCardColor,
                      borderRadius: BorderRadius.circular(AppRadius.kRadius20),
                    ),
                    child: const Text('Load more', style: AppTextStyles.bodyRegular),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.kRadiusCircle),
      ),
      child: Text(label, style: AppTextStyles.bodyRegular.copyWith(color: text, fontWeight: FontWeight.bold)),
    );
  }
}
