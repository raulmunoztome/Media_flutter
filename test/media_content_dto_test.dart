import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:media_tracker/data/dtos/media_content_dto.dart';
import 'package:media_tracker/domain/entities/media_content.dart';

Map<String, dynamic> movieJson() => {
      'code': 1,
      'title': 'Inception',
      'director': 'Christopher Nolan',
      'genre': 'Science Fiction',
      'releaseDate': '2010-07-16',
      'platform': 'Cinema',
      'type': 'P',
      'durationMinutes': 148,
      'seasons': null,
      'episodes': null,
    };

Map<String, dynamic> seriesJson() => {
      'code': 13,
      'title': 'Chernobyl',
      'director': 'Johan Renck',
      'genre': 'Historical Drama',
      'releaseDate': '2019-05-06',
      'platform': 'HBO',
      'type': 'S',
      'durationMinutes': null,
      'seasons': 1,
      'episodes': 5,
    };

void main() {
  group('MediaContentDto - fromJson', () {
    test('DTO01 fromJson con JSON de pelicula conserva los datos', () {
      final dto = MediaContentDto.fromJson(movieJson());
      expect(dto.code, 1);
      expect(dto.title, 'Inception');
      expect(dto.releaseDate, '2010-07-16');
      expect(dto.type, 'P');
      expect(dto.durationMinutes, 148);
    });

    test('DTO02 fromJson con JSON de serie conserva los datos', () {
      final dto = MediaContentDto.fromJson(seriesJson());
      expect(dto.type, 'S');
      expect(dto.seasons, 1);
      expect(dto.episodes, 5);
    });

    test('DTO03 fromJson con campos opcionales null los acepta', () {
      final dto = MediaContentDto.fromJson(movieJson());
      expect(dto.seasons, isNull);
      expect(dto.episodes, isNull);
    });
  });

  group('MediaContentDto - toEntity', () {
    test('DTO04 type "P" se convierte en MediaType.movie', () {
      final e = MediaContentDto.fromJson(movieJson()).toEntity();
      expect(e.type, MediaType.movie);
    });

    test('DTO05 type "S" se convierte en MediaType.series', () {
      final e = MediaContentDto.fromJson(seriesJson()).toEntity();
      expect(e.type, MediaType.series);
    });

    test('DTO06 releaseDate "2025-01-15" se convierte en DateTime', () {
      final json = movieJson()..['releaseDate'] = '2025-01-15';
      final e = MediaContentDto.fromJson(json).toEntity();
      expect(e.releaseDate, DateTime(2025, 1, 15));
    });

    test('DTO07 type desconocido "X" lanza ArgumentError', () {
      final json = movieJson()..['type'] = 'X';
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsArgumentError);
    });

    test('DTO08 type en minuscula "p" lanza ArgumentError', () {
      final json = movieJson()..['type'] = 'p';
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsArgumentError);
    });

    test('DTO09 type vacio lanza ArgumentError', () {
      final json = movieJson()..['type'] = '';
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsArgumentError);
    });

    test('DTO10 releaseDate con formato invalido lanza FormatException', () {
      final json = movieJson()..['releaseDate'] = 'no-es-una-fecha';
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsFormatException);
    });

    test('DTO11 toEntity aplica validaciones del dominio (code = 0)', () {
      final json = movieJson()..['code'] = 0;
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsArgumentError);
    });

    test('DTO12 toEntity aplica validaciones del dominio (pelicula con seasons)',
        () {
      final json = movieJson()..['seasons'] = 2;
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsArgumentError);
    });

    test('DTO13 toEntity aplica validaciones del dominio (serie sin episodes)',
        () {
      final json = seriesJson()..['episodes'] = null;
      expect(() => MediaContentDto.fromJson(json).toEntity(),
          throwsArgumentError);
    });
  });

  group('MediaContentDto - JSON real del proyecto', () {
    late List<dynamic> data;

    setUpAll(() {
      final file = File('assets/data/media_contents.json');
      data = jsonDecode(file.readAsStringSync()) as List<dynamic>;
    });

    test('DTO14 los 20 registros se convierten en entidades validas', () {
      final entities = data
          .map((e) => MediaContentDto.fromJson(e as Map<String, dynamic>)
              .toEntity())
          .toList();
      expect(entities.length, 20);
    });

    test('DTO15 el JSON contiene 12 peliculas y 8 series', () {
      final entities = data
          .map((e) => MediaContentDto.fromJson(e as Map<String, dynamic>)
              .toEntity())
          .toList();
      expect(entities.where((e) => e.type == MediaType.movie).length, 12);
      expect(entities.where((e) => e.type == MediaType.series).length, 8);
    });
  });
}
