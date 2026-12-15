
import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(
          Icons.movie_filter_rounded,
          size: 52,
          color: Color(0xFF14B8A6),
        ),

        const SizedBox(height: 16),

        Text(
          'MediaTracker',
          style: Theme.of(context).textTheme.headlineLarge,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 8),

        Text(
          'TU UNIVERSO AUDIOVISUAL',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            letterSpacing: 2,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
