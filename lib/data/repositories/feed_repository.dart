import 'package:pinterest_clone/data/datasources/pixabay_remote_ds.dart';
import 'package:pinterest_clone/data/models/pixabay_image.dart';

class FeedRepository {
  final PixabayRemoteDataSource remoteDataSource;

  FeedRepository(this.remoteDataSource);

  Future<List<PixabayImage>> getFeed(int page) async {
    return await remoteDataSource.fetchImages(page: page);
  }
}
