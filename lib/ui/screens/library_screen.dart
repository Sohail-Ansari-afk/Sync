import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../../models/reel.dart';
import '../../services/reel_service.dart';
import 'profile_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(
              icon: Icon(Icons.favorite_outline),
              text: 'Liked',
            ),
            Tab(
              icon: Icon(Icons.playlist_play_outlined),
              text: 'Playlists',
            ),
            Tab(
              icon: Icon(Icons.person_outline),
              text: 'Profile',
            ),
          ],
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.6),
          indicatorColor: theme.colorScheme.primary,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildLikedReelsTab(theme),
          _buildPlaylistsTab(theme),
          _buildProfileTab(theme),
        ],
      ),
    );
  }

  Widget _buildLikedReelsTab(ThemeData theme) {
    final likedReels = ReelService.getReels(); // In real app, get liked reels
    
    if (likedReels.isEmpty) {
      return _buildEmptyState(
        theme,
        icon: Icons.favorite_outline,
        title: 'No Liked Reels',
        subtitle: 'Start liking reels to see them here!',
      );
    }
    
    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppConstants.smallPadding,
        mainAxisSpacing: AppConstants.smallPadding,
        childAspectRatio: 0.8,
      ),
      itemCount: likedReels.length,
      itemBuilder: (context, index) {
        final reel = likedReels[index];
        return _buildLikedReelCard(reel, theme);
      },
    );
  }

  Widget _buildPlaylistsTab(ThemeData theme) {
    final playlists = _getDummyPlaylists();
    
    if (playlists.isEmpty) {
      return _buildEmptyState(
        theme,
        icon: Icons.playlist_play_outlined,
        title: 'No Playlists',
        subtitle: 'Create your first playlist to organize your favorite music!',
        actionText: 'Create Playlist',
        onAction: _createPlaylist,
      );
    }
    
    return ReorderableListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: playlists.length,
      onReorder: (oldIndex, newIndex) {
        setState(() {
          if (newIndex > oldIndex) {
            newIndex -= 1;
          }
          final item = playlists.removeAt(oldIndex);
          playlists.insert(newIndex, item);
        });
      },
      itemBuilder: (context, index) {
        final playlist = playlists[index];
        return _buildPlaylistCard(playlist, theme, index);
      },
    );
  }

  Widget _buildProfileTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        children: [
          _buildProfileStats(theme),
          const SizedBox(height: AppConstants.largePadding),
          _buildProfileActions(theme),
        ],
      ),
    );
  }

  Widget _buildLikedReelCard(Reel reel, ThemeData theme) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: theme.colorScheme.surfaceVariant,
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      size: 40,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Positioned(
                    top: AppConstants.smallPadding,
                    right: AppConstants.smallPadding,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${reel.duration}s',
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
          ),
          Padding(
            padding: const EdgeInsets.all(AppConstants.smallPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reel.songTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  reel.artist,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    Icon(
                      Icons.favorite,
                      size: 12,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${reel.likeCount}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaylistCard(Map<String, dynamic> playlist, ThemeData theme, int index) {
    return Card(
      key: ValueKey(playlist['id']),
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
          '${playlist['songCount']} songs',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () => _sharePlaylist(playlist),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () => _showPlaylistOptions(playlist),
            ),
          ],
        ),
        onTap: () => _openPlaylist(playlist),
      ),
    );
  }

  Widget _buildProfileStats(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
              child: Icon(
                Icons.person,
                size: 40,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Text(
              'Music Lover',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Text(
              '@musiclover123',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem(theme, 'Followers', '1.2K'),
                _buildStatItem(theme, 'Following', '456'),
                _buildStatItem(theme, 'Reels', '89'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(ThemeData theme, String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileActions(ThemeData theme) {
    return Column(
      children: [
        _buildActionTile(
          theme,
          icon: Icons.edit,
          title: 'Edit Profile',
          onTap: _editProfile,
        ),
        _buildActionTile(
          theme,
          icon: Icons.settings,
          title: 'Settings',
          onTap: _openSettings,
        ),
        _buildActionTile(
          theme,
          icon: Icons.help_outline,
          title: 'Help & Support',
          onTap: _openHelp,
        ),
        _buildActionTile(
          theme,
          icon: Icons.logout,
          title: 'Sign Out',
          onTap: _signOut,
          isDestructive: true,
        ),
      ],
    );
  }

  Widget _buildActionTile(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.smallPadding),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.red : theme.colorScheme.primary,
        ),
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: isDestructive ? Colors.red : null,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: theme.colorScheme.onSurface.withOpacity(0.4),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildEmptyState(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    String? actionText,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.largePadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: AppConstants.defaultPadding),
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionText),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getDummyPlaylists() {
    return [
      {
        'id': '1',
        'name': 'My Favorites',
        'songCount': 25,
      },
      {
        'id': '2',
        'name': 'Workout Mix',
        'songCount': 18,
      },
      {
        'id': '3',
        'name': 'Chill Vibes',
        'songCount': 32,
      },
    ];
  }

  void _createPlaylist() {
    // TODO: Implement create playlist
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create playlist functionality coming soon!')),
    );
  }

  void _sharePlaylist(Map<String, dynamic> playlist) {
    // TODO: Implement share playlist
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sharing ${playlist['name']}...')),
    );
  }

  void _showPlaylistOptions(Map<String, dynamic> playlist) {
    // TODO: Show playlist options menu
  }

  void _openPlaylist(Map<String, dynamic> playlist) {
    // TODO: Navigate to playlist details
  }

  void _editProfile() {
    // TODO: Navigate to edit profile
  }

  void _openSettings() {
    // TODO: Navigate to settings
  }

  void _openHelp() {
    // TODO: Navigate to help
  }

  void _signOut() {
    // TODO: Implement sign out
  }
}