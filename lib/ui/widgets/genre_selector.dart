import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class GenreSelector extends StatelessWidget {
  final List<String> selectedGenres;
  final Function(List<String>) onGenresChanged;

  const GenreSelector({
    super.key,
    required this.selectedGenres,
    required this.onGenresChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        // Selected Genres Display
        if (selectedGenres.isNotEmpty) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
              border: Border.all(
                color: theme.colorScheme.primary.withOpacity(0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selected Genres (${selectedGenres.length})',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConstants.smallPadding),
                Wrap(
                  spacing: AppConstants.smallPadding,
                  runSpacing: AppConstants.smallPadding,
                  children: selectedGenres.map((genre) => Chip(
                    label: Text(genre),
                    backgroundColor: theme.colorScheme.primary,
                    labelStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                    deleteIcon: const Icon(
                      Icons.close,
                      size: 16,
                      color: Colors.white,
                    ),
                    onDeleted: () {
                      final updatedGenres = List<String>.from(selectedGenres);
                      updatedGenres.remove(genre);
                      onGenresChanged(updatedGenres);
                    },
                  )).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
        ],
        
        // Genre Selection Grid
        Container(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            border: Border.all(
              color: theme.colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select your favorite genres',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppConstants.smallPadding),
              Text(
                'Tap to select/deselect genres',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: AppConstants.defaultPadding),
              _buildGenreGrid(theme),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGenreGrid(ThemeData theme) {
    return Wrap(
      spacing: AppConstants.smallPadding,
      runSpacing: AppConstants.smallPadding,
      children: AppConstants.musicGenres.map((genre) {
        final isSelected = selectedGenres.contains(genre);
        
        return GestureDetector(
          onTap: () {
            final updatedGenres = List<String>.from(selectedGenres);
            if (isSelected) {
              updatedGenres.remove(genre);
            } else {
              updatedGenres.add(genre);
            }
            onGenresChanged(updatedGenres);
          },
          child: AnimatedContainer(
            duration: AppConstants.shortAnimation,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.defaultPadding,
              vertical: AppConstants.smallPadding,
            ),
            decoration: BoxDecoration(
              color: isSelected 
                ? theme.colorScheme.primary
                : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected 
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: isSelected ? [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ] : null,
            ),
            child: Text(
              genre,
              style: theme.textTheme.bodySmall?.copyWith(
                color: isSelected 
                  ? Colors.white
                  : theme.colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
