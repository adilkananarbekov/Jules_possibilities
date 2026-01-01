import 'package:dio/dio.dart';
import 'package:pinterest_clone/core/constants/api_constants.dart';
import 'package:pinterest_clone/data/models/pixabay_image.dart';

class PixabayRemoteDataSource {
  final Dio dio;

  PixabayRemoteDataSource(this.dio);

  Future<List<PixabayImage>> fetchImages({required int page, int perPage = 20}) async {
    try {
      if (ApiConstants.apiKey.isEmpty) {
        throw Exception('API Key is missing. Please run with --dart-define=PIXABAY_API_KEY=...');
      }

      final response = await dio.get(
        '',
        queryParameters: {
          'key': ApiConstants.apiKey,
          'image_type': 'photo',
          'orientation': 'vertical',
          'safesearch': 'true',
          'page': page,
          'per_page': perPage,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final List<dynamic> hits = data['hits'];
        return hits.map((json) => PixabayImage.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load images: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
