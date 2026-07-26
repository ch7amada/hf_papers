import 'package:flutter/material.dart';

import '../../domain/entities/sort_option.dart';

/// Horizontal chip row + bottom sheet for choosing how the feed is ordered.
class SortSelector extends StatelessWidget {
  final SortOption selected;
  final ValueChanged<SortOption> onChanged;

  const SortSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: SortOption.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final option = SortOption.values[index];
          final isSelected = option == selected;
          return ChoiceChip(
            label: Text(option.label),
            selected: isSelected,
            onSelected: (_) => onChanged(option),
            avatar: Icon(
              _iconFor(option),
              size: 16,
              color: isSelected ? Colors.black : null,
            ),
          );
        },
      ),
    );
  }

  IconData _iconFor(SortOption option) {
    switch (option) {
      case SortOption.newest:
        return Icons.schedule;
      case SortOption.oldest:
        return Icons.history;
      case SortOption.mostPopular:
        return Icons.local_fire_department;
      case SortOption.mostDiscussed:
        return Icons.forum;
      case SortOption.titleAz:
        return Icons.sort_by_alpha;
    }
  }
}
