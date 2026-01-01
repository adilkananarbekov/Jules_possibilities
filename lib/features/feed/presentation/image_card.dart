import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../data/models/pixabay_image.dart';
import '../../../../core/constants/styles.dart';

class ImageCard extends StatelessWidget {
  final PixabayImage image;
  final VoidCallback? onTap;

  const ImageCard({
    super.key,
    required this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.imageRadius),
        child: Stack(
          children: [
            CachedNetworkImage(
              imageUrl: image.webformatURL,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: AppColors.card,
                highlightColor: Colors.grey[800]!,
                child: Container(
                  color: AppColors.card,
                  height: 200, // Approximate height for placeholder
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: AppColors.card,
                height: 200,
                child: const Center(child: Icon(Icons.error, color: AppColors.lightGray)),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(AppSizes.padding12),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, AppColors.darkOverlay],
                  ),
                ),
                child: Text(
                  image.tags.split(',').first.trim(),
                  style: AppTextStyles.bodyRegular.copyWith(fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
