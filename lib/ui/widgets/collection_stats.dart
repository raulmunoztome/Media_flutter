
import 'package:flutter/material.dart';

class CollectionStats extends StatelessWidget {
  final int movies;
  final int series;

  const CollectionStats({
    super.key,
    required this.movies,
    required this.series,
  });

  @override
  Widget build(BuildContext context) {
    final total = movies + series;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'MI COLECCIÓN',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStat(context, movies, 'Películas'),
            const SizedBox(width: 20),
            _buildStat(context, series, 'Series'),
            const SizedBox(width: 20),
            _buildStat(context, total, 'Total'),
          ],
        ),
      ],
    );
  }

  Widget _buildStat(BuildContext context, int value, String label) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 8,
          ),
          child: Column(
            children: [
              Text(
                value.toString(),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xFF14B8A6),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
