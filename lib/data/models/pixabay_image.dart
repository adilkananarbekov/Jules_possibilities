import 'package:equatable/equatable.dart';

class PixabayImage extends Equatable {
  final int id;
  final String webformatURL;
  final String tags;

  const PixabayImage({
    required this.id,
    required this.webformatURL,
    required this.tags,
  });

  factory PixabayImage.fromJson(Map<String, dynamic> json) {
    return PixabayImage(
      id: json['id'] as int,
      webformatURL: json['webformatURL'] as String,
      tags: json['tags'] as String,
    );
  }

  @override
  List<Object?> get props => [id, webformatURL, tags];
}
