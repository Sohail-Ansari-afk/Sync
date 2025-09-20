import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class AvatarPicker extends StatelessWidget {
  final String? selectedAvatar;
  final Function(String) onAvatarSelected;

  const AvatarPicker({
    super.key,
    required this.selectedAvatar,
    required this.onAvatarSelected,
  });

  static const List<String> _avatarOptions = [
    '🎵', '🎶', '🎤', '🎧', '🎸', '🥁',
    '🎹', '🎺', '🎻', '🎷', '🎼', '🎭',
    '🎨', '🌟', '⭐', '💫', '🔥', '💎',
    '🌈', '🎪', '🎯', '🎲', '🎮', '🎊',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          // Selected Avatar Display
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: selectedAvatar != null 
                ? theme.colorScheme.primary.withOpacity(0.1)
                : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: selectedAvatar != null 
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                selectedAvatar ?? '?',
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          
          const SizedBox(height: AppConstants.defaultPadding),
          
          // Avatar Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              crossAxisSpacing: AppConstants.smallPadding,
              mainAxisSpacing: AppConstants.smallPadding,
            ),
            itemCount: _avatarOptions.length,
            itemBuilder: (context, index) {
              final avatar = _avatarOptions[index];
              final isSelected = selectedAvatar == avatar;
              
              return GestureDetector(
                onTap: () => onAvatarSelected(avatar),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected 
                      ? theme.colorScheme.primary.withOpacity(0.2)
                      : theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected 
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline.withOpacity(0.2),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      avatar,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              );
            },
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          Text(
            'Tap an emoji to select your avatar',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
