import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/repositories/feed_repository.dart';
import 'feed_state.dart';

// Using .family or distinct providers to separate state for different screens
final feedProvider = StateNotifierProvider.family<FeedNotifier, FeedState, String>((ref, key) {
  return FeedNotifier(ref.watch(feedRepositoryProvider));
});

class FeedNotifier extends StateNotifier<FeedState> {
  final FeedRepository _repository;

  FeedNotifier(this._repository) : super(const FeedState()) {
    loadImages();
  }

  Future<void> loadImages() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final newImages = await _repository.getImages(page: state.page);

      if (newImages.isEmpty) {
        state = state.copyWith(isLoading: false, hasMore: false);
      } else {
        state = state.copyWith(
          items: [...state.items, ...newImages],
          isLoading: false,
          page: state.page + 1,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    state = const FeedState();
    await loadImages();
  }
}
