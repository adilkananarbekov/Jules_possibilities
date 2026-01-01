import 'package:equatable/equatable.dart';
import 'package:pinterest_clone/data/models/pixabay_image.dart';

class FeedState extends Equatable {
  final List<PixabayImage> items;
  final bool isLoading;
  final bool hasMore;
  final int page;
  final String? errorMessage;

  const FeedState({
    this.items = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.page = 1,
    this.errorMessage,
  });

  FeedState copyWith({
    List<PixabayImage>? items,
    bool? isLoading,
    bool? hasMore,
    int? page,
    String? errorMessage,
  }) {
    return FeedState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [items, isLoading, hasMore, page, errorMessage];
}
