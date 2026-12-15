
import 'package:flutter/material.dart';

enum MediaFilter {
  all,
  movies,
  series,
}

class MediaFilters extends StatelessWidget {
  final MediaFilter selectedFilter;
  final ValueChanged<MediaFilter> onFilterChanged;

  const MediaFilters({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 10,
      children: [
        _buildFilter('Todo', MediaFilter.all),
        _buildFilter('Películas', MediaFilter.movies),
        _buildFilter('Series', MediaFilter.series),
      ],
    );
  }

  Widget _buildFilter(String label, MediaFilter filter) {
    final isSelected = selectedFilter == filter;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onFilterChanged(filter),
      selectedColor: const Color(0xFF14B8A6),
      labelStyle: TextStyle(
        color: isSelected ? Colors.black : Colors.white,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: const Color(0xFF151F30),
      side: BorderSide.none,
    );
  }
}
