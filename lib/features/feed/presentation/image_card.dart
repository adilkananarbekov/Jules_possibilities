import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/constants/styles.dart';
import 'package:pinterest_clone/data/models/pixabay_image.dart';
import 'package:pinterest_clone/features/feed/presentation/pin_detail_screen.dart';
import 'package:shimmer/shimmer.dart';

class ImageCard extends StatelessWidget {
  final PixabayImage image;

  const ImageCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PinDetailScreen(
              image: image,
              relatedImages: const [], // In real app, pass filtered list or fetch new
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
        color: AppColors.kCardColor,
        borderRadius: BorderRadius.circular(AppRadius.kRadius12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Image
          CachedNetworkImage(
            imageUrl: image.webformatURL,
            fit: BoxFit.cover,
            placeholder: (context, url) => Shimmer.fromColors(
              baseColor: AppColors.kCardColor,
              highlightColor: AppColors.kLightGray.withOpacity(0.1),
              child: Container(
                color: AppColors.kCardColor,
                height: image.aspectRatio * 200, // Estimate height
              ),
            ),
            errorWidget: (context, url, error) => const Center(child: Icon(Icons.error)),
          ),

          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.kDarkOverlay,
                  ],
                  stops: [0.0, 0.6, 1.0],
                ),
              ),
            ),
          ),

          // Text Overlay
          Positioned(
            bottom: AppSpacing.kPadding12,
            left: AppSpacing.kPadding12,
            right: AppSpacing.kPadding12,
            child: Text(
              image.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodyRegular,
            ),
          ),
        ],
      ),
      ),
    );
  }
}
