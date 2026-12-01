import 'package:media_tracker/domain/entities/media_content.dart';

class MediaContentDto {
  final int code;
  final String title;
  final String director;
  final String genre;
  final String releaseDate;
  final String platform;
  final String type;
  final int? durationMinutes;
  final int? seasons;
  final int? episodes;

  MediaContentDto({
    required this.code,
    required this.title,
    required this.director,
    required this.genre,
    required this.releaseDate,
    required this.platform,
    required this.type,
    this.durationMinutes,
    this.seasons,
    this.episodes,
  });

  factory MediaContentDto.fromJson(Map<String, dynamic> json) {
    return MediaContentDto(
      code: json['code'],
      title: json['title'],
      director: json['director'],
      genre: json['genre'],
      releaseDate: json['releaseDate'],
      platform: json['platform'],
      type: json['type'],
      durationMinutes: json['durationMinutes'],
      seasons: json['seasons'],
      episodes: json['episodes'],
    );
  }
  MediaContent toEntity() {
    return MediaContent(
      code: code,
      title: title,
      director: director,
      genre: genre,
      releaseDate: DateTime.parse(releaseDate),
      platform: platform,
      type: switch (type) {
        'P' => MediaType.MOVIE,
        'S' => MediaType.SERIES,
        _ => throw ArgumentError('Tipo de contenido desconocido: $type'),
      },
      durationMinutes: durationMinutes,
      seasons: seasons,
      episodes: episodes,
    );
  }
}