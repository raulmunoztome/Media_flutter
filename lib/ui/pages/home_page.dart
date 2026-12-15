
import 'package:flutter/material.dart';
import 'package:media_tracker/data/services/mock_media_data.dart';
import 'package:media_tracker/domain/entities/media_content.dart';
import 'package:media_tracker/ui/widgets/app_header.dart';
import 'package:media_tracker/ui/widgets/collection_stats.dart';
import 'package:media_tracker/ui/widgets/media_card.dart';
import 'package:media_tracker/ui/widgets/media_filters.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  MediaFilter selectedFilter = MediaFilter.all;

  List<MediaContent> get mediaContents => MockMediaData.contents;

  List<MediaContent> get filteredMedia {
    switch (selectedFilter) {
      case MediaFilter.all:
        return mediaContents;
      case MediaFilter.movies:
        return mediaContents
            .where((media) => media.type == MediaType.movie)
            .toList();
      case MediaFilter.series:
        return mediaContents
            .where((media) => media.type == MediaType.series)
            .toList();
    }
  }

  int get movieCount => mediaContents
      .where((media) => media.type == MediaType.movie)
      .length;

  int get seriesCount => mediaContents
      .where((media) => media.type == MediaType.series)
      .length;

  Widget _buildSection({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF151F30),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF26364B),
        ),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0B1220),
              Color(0xFF172A42),
              Color(0xFF0B1220),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Presentación
                    _buildSection(
                      child: Column(
                        children: [
                          const AppHeader(),
                          const SizedBox(height: 24),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Estadísticas
                    _buildSection(
                      child: Column(
                        children: [
                          Text(
                            'Resumen de tu biblioteca',
                            style: Theme.of(context).textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          CollectionStats(
                            movies: movieCount,
                            series: seriesCount,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Colección y filtros
                    _buildSection(
                      child: Column(
                        children: [
                          Text(
                            'Explorar colección',
                            style: Theme.of(context).textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          MediaFilters(
                            selectedFilter: selectedFilter,
                            onFilterChanged: (filter) {
                              setState(() {
                                selectedFilter = filter;
                              });
                            },
                          ),
                          const SizedBox(height: 28),
                          const Divider(
                            color: Color(0xFF334155),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Tus contenidos',
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          if (filteredMedia.isEmpty)
                            const Text(
                              'No hay contenidos para mostrar.',
                              textAlign: TextAlign.center,
                            )
                          else
                            ...filteredMedia.map(
                                  (media) => MediaCard(media: media),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
