enum MediaType { MOVIE, SERIES }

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
    if (this.code < 1) {
      throw ArgumentError("Codigo mayor que cero necesario");
    }
    if (this.title
        .trim()
        .isEmpty) {
      throw ArgumentError("Titulo no puede estar vacio");
    }
    if (this.director
        .trim()
        .isEmpty) {
      throw ArgumentError("Director no puede estar vacio");
    }
    if (this.genre
        .trim()
        .isEmpty) {
      throw ArgumentError("Genero no puede estar vacio");
    }
    if (this.platform
        .trim()
        .isEmpty) {
      throw ArgumentError("Plataforma no puede estar vacia");
    }
    if (this.releaseDate.isBefore(DateTime.now())) {
      throw ArgumentError("Fecha de lanzamiento no puede ser en el pasado");
    }
    if (this.type == MediaType.MOVIE && this.durationMinutes == null) {
      throw ArgumentError("La duracion de una pelicula no puede ser nula");
    }
  }
}