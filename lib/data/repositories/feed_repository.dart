import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/pixabay_api.dart';
import '../models/pixabay_image.dart';

final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  return FeedRepository(ref.watch(pixabayApiProvider));
});

class FeedRepository {
  final PixabayApi _api;

  FeedRepository(this._api);

  Future<List<PixabayImage>> getImages({
    required int page,
    int perPage = 20,
    String query = '',
  }) {
    return _api.fetchImages(page: page, perPage: perPage, query: query);
  }
}
