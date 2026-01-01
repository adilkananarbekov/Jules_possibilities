import 'package:equatable/equatable.dart';

class PixabayImage extends Equatable {
  final int id;
  final String webformatURL;
  final String tags;
  final String user;
  final int webformatWidth;
  final int webformatHeight;
  final int imageWidth;
  final int imageHeight;

  const PixabayImage({
    required this.id,
    required this.webformatURL,
    required this.tags,
    required this.user,
    required this.webformatWidth,
    required this.webformatHeight,
    required this.imageWidth,
    required this.imageHeight,
  });

  factory PixabayImage.fromJson(Map<String, dynamic> json) {
    return PixabayImage(
      id: json['id'] as int,
      webformatURL: json['webformatURL'] as String,
      tags: json['tags'] as String? ?? '',
      user: json['user'] as String? ?? 'Unknown',
      webformatWidth: json['webformatWidth'] as int? ?? 100,
      webformatHeight: json['webformatHeight'] as int? ?? 100,
      imageWidth: json['imageWidth'] as int? ?? 100,
      imageHeight: json['imageHeight'] as int? ?? 100,
    );
  }

  // Helper to calculate aspect ratio for Masonry
  double get aspectRatio {
    if (webformatHeight == 0) return 1.0;
    return webformatWidth / webformatHeight;
  }

  // Helper to get formatted title (capitalized first letter)
  String get title {
     if (tags.isEmpty) return 'Untitled';
     final splitTags = tags.split(',');
     if (splitTags.isNotEmpty) {
       final first = splitTags.first.trim();
       if (first.isNotEmpty) {
         return first[0].toUpperCase() + first.substring(1);
       }
     }
     return tags;
  }

  @override
  List<Object?> get props => [id, webformatURL, tags, user, webformatWidth, webformatHeight];
}
