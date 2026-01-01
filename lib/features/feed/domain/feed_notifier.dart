import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinterest_clone/data/repositories/feed_repository.dart';
import 'package:pinterest_clone/features/feed/domain/feed_state.dart';

class FeedNotifier extends StateNotifier<FeedState> {
  final FeedRepository _repository;

  FeedNotifier(this._repository) : super(const FeedState()) {
    loadNextPage();
  }

  Future<void> loadNextPage() async {
    // Prevent duplicate requests or loading if no more items
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final newItems = await _repository.getFeed(state.page);

      if (newItems.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          hasMore: false,
        );
      } else {
        state = state.copyWith(
          items: [...state.items, ...newItems],
          isLoading: false,
          page: state.page + 1,
          hasMore: true, // Assuming there might be more if we got some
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
    await loadNextPage();
  }
}
