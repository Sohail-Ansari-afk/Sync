import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: _openSettings,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(theme),
            _buildStatsSection(theme),
            _buildContentTabs(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.largePadding),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: theme.colorScheme.primary,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.colorScheme.surface,
                      width: 2,
                    ),
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 16,
                    ),
                    onPressed: _changeProfilePicture,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Text(
            'Music Lover',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            '@musiclover123',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            'Creating amazing music experiences • 2 years on the platform',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _editProfile,
                icon: const Icon(Icons.edit),
                label: const Text('Edit Profile'),
              ),
              const SizedBox(width: AppConstants.smallPadding),
              OutlinedButton.icon(
                onPressed: _shareProfile,
                icon: const Icon(Icons.share),
                label: const Text('Share'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem(theme, 'Followers', '1.2K', _showFollowers),
              _buildStatItem(theme, 'Following', '456', _showFollowing),
              _buildStatItem(theme, 'Reels', '89', _showReels),
              _buildStatItem(theme, 'Likes', '5.6K', _showLikes),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(ThemeData theme, String label, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentTabs(ThemeData theme) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            tabs: const [
              Tab(
                icon: Icon(Icons.video_library_outlined),
                text: 'Reels',
              ),
              Tab(
                icon: Icon(Icons.playlist_play_outlined),
                text: 'Playlists',
              ),
            ],
            labelColor: theme.colorScheme.primary,
            unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.6),
            indicatorColor: theme.colorScheme.primary,
          ),
          SizedBox(
            height: 400,
            child: TabBarView(
              children: [
                _buildReelsGrid(theme),
                _buildPlaylistsList(theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReelsGrid(ThemeData theme) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppConstants.smallPadding,
        mainAxisSpacing: AppConstants.smallPadding,
        childAspectRatio: 0.8,
      ),
      itemCount: 12, // Dummy count
      itemBuilder: (context, index) {
        return _buildReelThumbnail(theme, index);
      },
    );
  }

  Widget _buildReelThumbnail(ThemeData theme, int index) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        color: theme.colorScheme.surfaceVariant,
        child: Stack(
          children: [
            Center(
              child: Icon(
                Icons.play_circle_outline,
                size: 30,
                color: theme.colorScheme.primary,
              ),
            ),
            Positioned(
              bottom: 4,
              left: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${(index + 1) * 15}s',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaylistsList(ThemeData theme) {
    final playlists = [
      {'name': 'My Favorites', 'count': 25, 'isPublic': true},
      {'name': 'Workout Mix', 'count': 18, 'isPublic': false},
      {'name': 'Chill Vibes', 'count': 32, 'isPublic': true},
      {'name': 'Party Hits', 'count': 22, 'isPublic': true},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: playlists.length,
      itemBuilder: (context, index) {
        final playlist = playlists[index];
        return _buildPlaylistItem(theme, playlist);
      },
    );
  }

  Widget _buildPlaylistItem(ThemeData theme, Map<String, dynamic> playlist) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.smallPadding),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
          child: Icon(
            Icons.playlist_play,
            color: theme.colorScheme.primary,
          ),
        ),
        title: Text(
          playlist['name'],
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${playlist['count']} songs • ${playlist['isPublic'] ? 'Public' : 'Private'}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (playlist['isPublic'])
              Icon(
                Icons.public,
                size: 16,
                color: theme.colorScheme.onSurface.withOpacity(0.4),
              ),
            const SizedBox(width: AppConstants.smallPadding),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
          ],
        ),
        onTap: () => _openPlaylist(playlist),
      ),
    );
  }

  void _changeProfilePicture() {
    // TODO: Implement profile picture change
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Change profile picture functionality coming soon!')),
    );
  }

  void _editProfile() {
    // TODO: Navigate to edit profile
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit profile functionality coming soon!')),
    );
  }

  void _shareProfile() {
    // TODO: Implement profile sharing
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share profile functionality coming soon!')),
    );
  }

  void _showFollowers() {
    // TODO: Show followers list
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Followers: 1,234')),
    );
  }

  void _showFollowing() {
    // TODO: Show following list
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Following: 456')),
    );
  }

  void _showReels() {
    // TODO: Show user's reels
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('User reels: 89')),
    );
  }

  void _showLikes() {
    // TODO: Show liked reels
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Total likes: 5,678')),
    );
  }

  void _openPlaylist(Map<String, dynamic> playlist) {
    // TODO: Navigate to playlist details
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening ${playlist['name']}...')),
    );
  }

  void _openSettings() {
    // TODO: Navigate to settings
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings functionality coming soon!')),
    );
  }
}
