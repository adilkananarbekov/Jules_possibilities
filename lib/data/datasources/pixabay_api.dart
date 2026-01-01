import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_client.dart';
import '../models/pixabay_image.dart';

final pixabayApiProvider = Provider<PixabayApi>((ref) {
  return PixabayApi(DioClient().dio);
});

class PixabayApi {
  final Dio _dio;

  PixabayApi(this._dio);

  Future<List<PixabayImage>> fetchImages({
    required int page,
    int perPage = 20,
    String query = '',
  }) async {
    const apiKey = String.fromEnvironment('PIXABAY_API_KEY');

    // Fallback if key is missing during development/testing
    if (apiKey.isEmpty) {
      // It is better to fail or log a warning. For now we just print.
      print('Warning: PIXABAY_API_KEY is not set.');
    }

    try {
      final response = await _dio.get(
        '',
        queryParameters: {
          'key': apiKey,
          'image_type': 'photo',
          'orientation': 'vertical',
          'safesearch': 'true',
          'page': page,
          'per_page': perPage,
          if (query.isNotEmpty) 'q': query,
        },
      );

      final List hits = response.data['hits'];
      return hits.map((e) => PixabayImage.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to load images: $e');
    }
  }
}
