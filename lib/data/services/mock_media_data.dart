
import 'package:media_tracker/domain/entities/media_content.dart';

class MockMediaData {
  static final List<MediaContent> contents = [
    MediaContent(
      code: 1,
      title: 'Inception',
      director: 'Christopher Nolan',
      genre: 'Ciencia ficción',
      releaseDate: DateTime(2010, 7, 16),
      platform: 'Max',
      type: MediaType.movie,
      durationMinutes: 148,
    ),
    MediaContent(
      code: 2,
      title: 'Interstellar',
      director: 'Christopher Nolan',
      genre: 'Ciencia ficción',
      releaseDate: DateTime(2014, 11, 7),
      platform: 'Paramount+',
      type: MediaType.movie,
      durationMinutes: 169,
    ),
    MediaContent(
      code: 3,
      title: 'The Dark Knight',
      director: 'Christopher Nolan',
      genre: 'Acción',
      releaseDate: DateTime(2008, 7, 18),
      platform: 'Max',
      type: MediaType.movie,
      durationMinutes: 152,
    ),
    MediaContent(
      code: 4,
      title: 'Chernobyl',
      director: 'Johan Renck',
      genre: 'Drama',
      releaseDate: DateTime(2019, 5, 6),
      platform: 'Max',
      type: MediaType.series,
      seasons: 1,
      episodes: 5,
    ),
    MediaContent(
      code: 5,
      title: 'The Queen’s Gambit',
      director: 'Scott Frank',
      genre: 'Drama',
      releaseDate: DateTime(2020, 10, 23),
      platform: 'Netflix',
      type: MediaType.series,
      seasons: 1,
      episodes: 7,
    ),
  ];
}
