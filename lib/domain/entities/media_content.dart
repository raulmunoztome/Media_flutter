enum MediaType { movie, series }

class MediaContent {
  final int code;
  final String title;
  final String director;
  final String genre;
  final DateTime releaseDate;
  final String platform;
  final MediaType type;
  final int? durationMinutes;
  final int? seasons;
  final int? episodes;

  MediaContent({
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
  }) {
    // Validaciones comunes
    if (code <= 0) {
      throw ArgumentError.value(code, 'code', 'Debe ser un entero positivo');
    }
    _requireText(title, 'title');
    _requireText(director, 'director');
    _requireText(genre, 'genre');
    _requireText(platform, 'platform');

    // releaseDate es un DateTime no nulo, por lo que ya es una fecha valida
    // (el texto invalido se rechaza en el DTO con DateTime.parse).
    // Se permiten fechas futuras: no se valida contra DateTime.now().

    // Validaciones especificas segun el tipo
    switch (type) {
      case MediaType.movie:
        if (durationMinutes == null || durationMinutes! <= 0) {
          throw ArgumentError.value(durationMinutes, 'durationMinutes',
              'Una pelicula requiere una duracion positiva');
        }
        if (seasons != null || episodes != null) {
          throw ArgumentError(
              'Una pelicula no puede tener temporadas ni episodios');
        }
      case MediaType.series:
        if (seasons == null || seasons! <= 0) {
          throw ArgumentError.value(seasons, 'seasons',
              'Una serie requiere un numero positivo de temporadas');
        }
        if (episodes == null || episodes! <= 0) {
          throw ArgumentError.value(episodes, 'episodes',
              'Una serie requiere un numero positivo de episodios');
        }
        if (durationMinutes != null) {
          throw ArgumentError(
              'Una serie no puede tener duracion en minutos');
        }
    }
  }

  static void _requireText(String value, String name) {
    if (value.trim().isEmpty) {
      throw ArgumentError.value(
          value, name, 'No puede estar vacio ni contener solo espacios');
    }
  }
}
