import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/constants/styles.dart';

// Since we don't have a Board API, we'll mock some data for the UI requirement
class BoardsScreen extends StatelessWidget {
  const BoardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.kBackgroundColor,
        elevation: 0,
        title: Row(
          children: [
            _buildFilterChip('All'),
            const SizedBox(width: 8),
            _buildFilterChip('Last update'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.kWhite),
            onPressed: () {},
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSpacing.kPadding16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.kCardSpacing,
          mainAxisSpacing: AppSpacing.kPadding20,
          childAspectRatio: 0.8, // Adjust based on card content
        ),
        itemCount: 6, // Mock items
        itemBuilder: (context, index) {
          return _buildBoardCard(index);
        },
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.kCardColor,
        borderRadius: BorderRadius.circular(AppRadius.kRadius20),
      ),
      alignment: Alignment.center,
      child: Text(label, style: AppTextStyles.bodyRegular.copyWith(fontSize: 14)),
    );
  }

  Widget _buildBoardCard(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 2x2 Collage Container
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.kCardColor,
              borderRadius: BorderRadius.circular(AppRadius.kRadius20),
            ),
            padding: const EdgeInsets.all(4), // Simulate spacing inside card if needed?
            // "Display a 2x2 collage of images with 8dp spacing and 12dp radius"
            // Wait, usually the collage images themselves have radius?
            // "Board card border radius 20dp. Collage image border radius 12dp."
            // This implies the images inside have radius.
            clipBehavior: Clip.none,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: _mockImage(12)),
                      const SizedBox(height: 8),
                      Expanded(child: _mockImage(12)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: _mockImage(12)),
                      const SizedBox(height: 8),
                      Expanded(child: _mockImage(12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('Board ${index + 1}', style: AppTextStyles.headingMedium.copyWith(fontSize: 16)),
        Text('${(index + 1) * 5} pins • 2d', style: AppTextStyles.caption),
      ],
    );
  }

  Widget _mockImage(double radius) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
