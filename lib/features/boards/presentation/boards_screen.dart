import 'package:flutter/material.dart';
import '../../core/constants/styles.dart';
import '../../core/constants/app_icons.dart';
import '../board_detail/presentation/board_detail_screen.dart';

class BoardsScreen extends StatelessWidget {
  const BoardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.75, // Adjust based on content
                ),
                itemCount: 4, // Demo items
                itemBuilder: (context, index) {
                  return _buildBoardCard(context, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _buildFilterChip('All'),
          const SizedBox(width: 8),
          _buildFilterChip('Last update'),
          const Spacer(),
          const Icon(AppIcons.magnifier, color: AppColors.white),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: AppTextStyles.bodyRegular.copyWith(fontSize: 14)),
    );
  }

  Widget _buildBoardCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const BoardDetailScreen()),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppSizes.cardRadius),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(child: _buildMiniImage()),
                        const SizedBox(width: 8),
                        Expanded(child: _buildMiniImage()),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(child: _buildMiniImage()),
                        const SizedBox(width: 8),
                        Expanded(child: _buildMiniImage()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Beach travel ideas', style: AppTextStyles.headingMedium),
          const SizedBox(height: 4),
          Row(
            children: [
              const Text('148 pins • 3d', style: AppTextStyles.caption),
              const Spacer(),
               // Placeholder for collaborators
              CircleAvatar(
                radius: 10,
                backgroundColor: Colors.grey[800],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniImage() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(AppSizes.imageRadius),
      ),
    );
  }
}
