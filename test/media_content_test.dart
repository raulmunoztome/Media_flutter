import 'package:flutter_test/flutter_test.dart';
import 'package:media_tracker/domain/entities/media_content.dart';

/// Crea una pelicula valida; los parametros permiten romper una condicion.
MediaContent movie({
  int code = 1,
  String title = 'Inception',
  String director = 'Christopher Nolan',
  String genre = 'Science Fiction',
  DateTime? releaseDate,
  String platform = 'Cinema',
  int? durationMinutes = 148,
  int? seasons,
  int? episodes,
}) {
  return MediaContent(
    code: code,
    title: title,
    director: director,
    genre: genre,
    releaseDate: releaseDate ?? DateTime(2010, 7, 16),
    platform: platform,
    type: MediaType.movie,
    durationMinutes: durationMinutes,
    seasons: seasons,
    episodes: episodes,
  );
}

/// Crea una serie valida; los parametros permiten romper una condicion.
MediaContent series({
  int? seasons = 1,
  int? episodes = 5,
  int? durationMinutes,
}) {
  return MediaContent(
    code: 13,
    title: 'Chernobyl',
    director: 'Johan Renck',
    genre: 'Historical Drama',
    releaseDate: DateTime(2019, 5, 6),
    platform: 'HBO',
    type: MediaType.series,
    durationMinutes: durationMinutes,
    seasons: seasons,
    episodes: episodes,
  );
}

void main() {
  group('MediaContent - validaciones comunes', () {
    test('MC01 pelicula valida se crea correctamente', () {
      final m = movie();
      expect(m.code, 1);
      expect(m.type, MediaType.movie);
      expect(m.durationMinutes, 148);
      expect(m.seasons, isNull);
      expect(m.episodes, isNull);
    });

    test('MC02 serie valida se crea correctamente', () {
      final m = series();
      expect(m.type, MediaType.series);
      expect(m.seasons, 1);
      expect(m.episodes, 5);
      expect(m.durationMinutes, isNull);
    });

    test('MC03 code = 1 (limite valido) se crea correctamente', () {
      expect(movie(code: 1).code, 1);
    });

    test('MC04 code = 0 (limite invalido) lanza ArgumentError', () {
      expect(() => movie(code: 0), throwsArgumentError);
    });

    test('MC05 code = -1 lanza ArgumentError', () {
      expect(() => movie(code: -1), throwsArgumentError);
    });

    test('MC06 title vacio lanza ArgumentError', () {
      expect(() => movie(title: ''), throwsArgumentError);
    });

    test('MC07 title solo con espacios lanza ArgumentError', () {
      expect(() => movie(title: '   '), throwsArgumentError);
    });

    test('MC08 director vacio lanza ArgumentError', () {
      expect(() => movie(director: ''), throwsArgumentError);
    });

    test('MC09 director solo con espacios lanza ArgumentError', () {
      expect(() => movie(director: '  '), throwsArgumentError);
    });

    test('MC10 genre vacio lanza ArgumentError', () {
      expect(() => movie(genre: ''), throwsArgumentError);
    });

    test('MC11 genre solo con espacios lanza ArgumentError', () {
      expect(() => movie(genre: '  '), throwsArgumentError);
    });

    test('MC12 platform vacia lanza ArgumentError', () {
      expect(() => movie(platform: ''), throwsArgumentError);
    });

    test('MC13 platform solo con espacios lanza ArgumentError', () {
      expect(() => movie(platform: '  '), throwsArgumentError);
    });

    test('MC14 fecha futura se permite', () {
      final future = DateTime.now().add(const Duration(days: 365));
      expect(movie(releaseDate: future).releaseDate, future);
    });

    test('MC15 fecha pasada se permite', () {
      final past = DateTime(1999, 3, 31);
      expect(movie(releaseDate: past).releaseDate, past);
    });
  });

  group('MediaContent - validaciones de pelicula', () {
    test('MC16 pelicula con durationMinutes null lanza ArgumentError', () {
      expect(() => movie(durationMinutes: null), throwsArgumentError);
    });

    test('MC17 pelicula con durationMinutes = 0 (limite) lanza ArgumentError',
        () {
      expect(() => movie(durationMinutes: 0), throwsArgumentError);
    });

    test('MC18 pelicula con durationMinutes = 1 (limite valido) se crea', () {
      expect(movie(durationMinutes: 1).durationMinutes, 1);
    });

    test('MC19 pelicula con durationMinutes negativo lanza ArgumentError', () {
      expect(() => movie(durationMinutes: -90), throwsArgumentError);
    });

    test('MC20 pelicula con seasons informado lanza ArgumentError', () {
      expect(() => movie(seasons: 2), throwsArgumentError);
    });

    test('MC21 pelicula con episodes informado lanza ArgumentError', () {
      expect(() => movie(episodes: 10), throwsArgumentError);
    });
  });

  group('MediaContent - validaciones de serie', () {
    test('MC22 serie con seasons null lanza ArgumentError', () {
      expect(() => series(seasons: null), throwsArgumentError);
    });

    test('MC23 serie con seasons = 0 (limite) lanza ArgumentError', () {
      expect(() => series(seasons: 0), throwsArgumentError);
    });

    test('MC24 serie con episodes null lanza ArgumentError', () {
      expect(() => series(episodes: null), throwsArgumentError);
    });

    test('MC25 serie con episodes = 0 (limite) lanza ArgumentError', () {
      expect(() => series(episodes: 0), throwsArgumentError);
    });

    test('MC26 serie con seasons = 1 y episodes = 1 (limite valido) se crea',
        () {
      final m = series(seasons: 1, episodes: 1);
      expect(m.seasons, 1);
      expect(m.episodes, 1);
    });

    test('MC27 serie con durationMinutes informado lanza ArgumentError', () {
      expect(() => series(durationMinutes: 50), throwsArgumentError);
    });

    test('MC28 serie con seasons negativo lanza ArgumentError', () {
      expect(() => series(seasons: -1), throwsArgumentError);
    });
  });
}
