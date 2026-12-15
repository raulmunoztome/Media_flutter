
import 'package:flutter/material.dart';
import 'package:media_tracker/domain/entities/media_content.dart';

class MediaCard extends StatelessWidget {
  final MediaContent media;

  const MediaCard({
    super.key,
    required this.media,
  });

  @override
  Widget build(BuildContext context) {
    final isMovie = media.type == MediaType.movie;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              isMovie
                  ? Icons.movie_creation_outlined
                  : Icons.tv_rounded,
              size: 48,
              color: const Color(0xFF14B8A6),
            ),

            const SizedBox(height: 14),

            Text(
              media.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              media.director,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 14),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildTag(media.genre),
                _buildTag(media.platform),
                _buildTag(isMovie ? 'Película' : 'Serie'),
              ],
            ),

            const SizedBox(height: 14),

            Text(
              isMovie
                  ? '${media.durationMinutes} minutos'
                  : '${media.seasons} temporadas · ${media.episodes} episodios',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 6),

            Text(
              'Estreno: ${media.releaseDate.year}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF203448),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF5EEAD4),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
