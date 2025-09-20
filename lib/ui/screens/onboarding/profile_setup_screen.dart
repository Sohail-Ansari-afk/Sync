import 'package:flutter/material.dart';
import '../../../constants/app_constants.dart';
import '../../widgets/avatar_picker.dart';
import '../../widgets/genre_selector.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _bioController = TextEditingController();
  
  bool _isLoading = false;
  String? _selectedAvatar;
  List<String> _selectedGenres = [];
  List<String> _selectedArtists = [];

  @override
  void dispose() {
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _handleComplete() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedGenres.isEmpty) {
      _showSnackBar('Please select at least one music genre');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Simulate API call to save profile
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        // Navigate to main app (home screen)
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/main',
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar('Failed to save profile. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.largePadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Text(
                'Let\'s set up your profile',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppConstants.smallPadding),
              
              Text(
                'Tell us about yourself so we can personalize your music experience',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // Avatar Selection
              _buildAvatarSection(theme),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // Username Field
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person_outlined),
                  hintText: 'Choose a unique username',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a username';
                  }
                  if (value.length < 3) {
                    return 'Username must be at least 3 characters';
                  }
                  if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
                    return 'Username can only contain letters, numbers, and underscores';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: AppConstants.defaultPadding),
              
              // Bio Field
              TextFormField(
                controller: _bioController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Bio (Optional)',
                  prefixIcon: Icon(Icons.description_outlined),
                  hintText: 'Tell us about your music taste...',
                  alignLabelWithHint: true,
                ),
                maxLength: 150,
              ),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // Music Genres Section
              _buildGenresSection(theme),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // Favorite Artists Section
              _buildArtistsSection(theme),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // Complete Button
              _buildCompleteButton(theme),
              
              const SizedBox(height: AppConstants.defaultPadding),
              
              // Skip Option
              TextButton(
                onPressed: _isLoading ? null : () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/main',
                    (route) => false,
                  );
                },
                child: Text(
                  'Skip for now',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose your avatar',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.smallPadding),
        AvatarPicker(
          selectedAvatar: _selectedAvatar,
          onAvatarSelected: (avatar) => setState(() => _selectedAvatar = avatar),
        ),
      ],
    );
  }

  Widget _buildGenresSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Music Genres',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.smallPadding),
        Text(
          'Select your favorite music genres (at least one required)',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        GenreSelector(
          selectedGenres: _selectedGenres,
          onGenresChanged: (genres) => setState(() => _selectedGenres = genres),
        ),
      ],
    );
  }

  Widget _buildArtistsSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Favorite Artists',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.smallPadding),
        Text(
          'Add some of your favorite artists (optional)',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        _buildArtistInput(theme),
        if (_selectedArtists.isNotEmpty) ...[
          const SizedBox(height: AppConstants.defaultPadding),
          _buildSelectedArtists(theme),
        ],
      ],
    );
  }

  Widget _buildArtistInput(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            decoration: const InputDecoration(
              labelText: 'Artist name',
              prefixIcon: Icon(Icons.music_note_outlined),
              hintText: 'Enter artist name',
            ),
            onFieldSubmitted: (value) {
              if (value.trim().isNotEmpty && !_selectedArtists.contains(value.trim())) {
                setState(() => _selectedArtists.add(value.trim()));
              }
            },
          ),
        ),
        const SizedBox(width: AppConstants.smallPadding),
        IconButton(
          onPressed: () {
            // Show artist search dialog
            _showArtistSearchDialog(theme);
          },
          icon: const Icon(Icons.search),
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedArtists(ThemeData theme) {
    return Wrap(
      spacing: AppConstants.smallPadding,
      runSpacing: AppConstants.smallPadding,
      children: _selectedArtists.map((artist) => Chip(
        label: Text(artist),
        onDeleted: () => setState(() => _selectedArtists.remove(artist)),
        deleteIcon: const Icon(Icons.close, size: 18),
      )).toList(),
    );
  }

  Widget _buildCompleteButton(ThemeData theme) {
    return SizedBox(
      height: AppConstants.buttonHeight,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleComplete,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
        ),
        child: _isLoading
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Text(
              'Complete Setup',
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
      ),
    );
  }

  void _showArtistSearchDialog(ThemeData theme) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search Artists'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Search for artists',
                  prefixIcon: Icon(Icons.search),
                ),
                onFieldSubmitted: (value) {
                  if (value.trim().isNotEmpty && !_selectedArtists.contains(value.trim())) {
                    setState(() => _selectedArtists.add(value.trim()));
                  }
                  Navigator.of(context).pop();
                },
              ),
              const SizedBox(height: AppConstants.defaultPadding),
              // Popular artists suggestions
              Text(
                'Popular Artists',
                style: theme.textTheme.titleSmall,
              ),
              const SizedBox(height: AppConstants.smallPadding),
              Wrap(
                spacing: AppConstants.smallPadding,
                children: [
                  'Taylor Swift',
                  'Drake',
                  'Billie Eilish',
                  'The Weeknd',
                  'Ariana Grande',
                  'Ed Sheeran',
                ].map((artist) => ActionChip(
                  label: Text(artist),
                  onPressed: () {
                    if (!_selectedArtists.contains(artist)) {
                      setState(() => _selectedArtists.add(artist));
                    }
                    Navigator.of(context).pop();
                  },
                )).toList(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}
