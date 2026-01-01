import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/constants/styles.dart';

class BoardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> imageUrls; // Expecting up to 4 images for collage

  const BoardCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrls,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Collage Card
        Container(
          height: 160, // Approximate height for the collage
          decoration: BoxDecoration(
            color: AppColors.kCardColor,
            borderRadius: BorderRadius.circular(AppRadius.kRadius20),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              // Main Left Image (Large) or First Column
              // Design says 2x2 collage.
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: _buildImage(0)),
                    const SizedBox(height: 1), // Thin line or strict spacing? Design says 8dp spacing inside card.
                  ],
                ),
              ),
              const SizedBox(width: 1),
              // Right Column
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: _buildImage(1)),
                    const SizedBox(height: 1),
                    Expanded(child: _buildImage(2)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.kPadding8),
        Text(title, style: AppTextStyles.headingMedium.copyWith(fontSize: 16)),
        Text(subtitle, style: AppTextStyles.caption),
      ],
    );
  }

  Widget _buildImage(int index) {
    // Placeholder logic since we don't have board data API
    if (index < imageUrls.length) {
       // In a real app, use CachedNetworkImage
       return Container(
         color: Colors.grey[800],
         // child: Image.network(imageUrls[index], fit: BoxFit.cover),
       );
    }
    return Container(color: AppColors.kCardColor);
  }
}
