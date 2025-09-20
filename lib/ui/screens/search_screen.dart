import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../../models/reel.dart';
import '../../models/party.dart';
import '../../services/reel_service.dart';
import '../../services/party_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Reels', 'Songs', 'Parties'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
            child: Column(
              children: [
                // Search Bar
                GestureDetector(
                  onTap: () {
                    showSearch(
                      context: context,
                      delegate: MusicSearchDelegate(),
                    );
                  },
                  child: SearchBar(
                    hintText: 'Search songs, artists, parties...',
                    leading: Icon(
                      Icons.search,
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                    trailing: [
                      Icon(
                        Icons.search,
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.smallPadding),
                // Filter Chips
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    itemBuilder: (context, index) {
                      final filter = _filters[index];
                      final isSelected = _selectedFilter == filter;
                      
                      return Padding(
                        padding: const EdgeInsets.only(right: AppConstants.smallPadding),
                        child: FilterChip(
                          label: Text(filter),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },
                          selectedColor: theme.colorScheme.primary.withOpacity(0.2),
                          checkmarkColor: theme.colorScheme.primary,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: _buildSearchContent(theme),
    );
  }

  Widget _buildSearchContent(ThemeData theme) {
    switch (_selectedFilter) {
      case 'Reels':
        return _buildReelsResults(theme);
      case 'Songs':
        return _buildSongsResults(theme);
      case 'Parties':
        return _buildPartiesResults(theme);
      default:
        return _buildAllResults(theme);
    }
  }

  Widget _buildAllResults(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Trending',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          _buildTrendingReels(theme),
          const SizedBox(height: AppConstants.largePadding),
          Text(
            'Popular Parties',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          _buildPopularParties(theme),
        ],
      ),
    );
  }

  Widget _buildReelsResults(ThemeData theme) {
    final reels = ReelService.getReels();
    
    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppConstants.smallPadding,
        mainAxisSpacing: AppConstants.smallPadding,
        childAspectRatio: 0.8,
      ),
      itemCount: reels.length,
      itemBuilder: (context, index) {
        final reel = reels[index];
        return _buildReelCard(reel, theme);
      },
    );
  }

  Widget _buildSongsResults(ThemeData theme) {
    final reels = ReelService.getReels();
    
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: reels.length,
      itemBuilder: (context, index) {
        final reel = reels[index];
        return _buildSongTile(reel, theme);
      },
    );
  }

  Widget _buildPartiesResults(ThemeData theme) {
    final parties = []; // TODO: Add getParties() method to PartyService
    
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: parties.length,
      itemBuilder: (context, index) {
        final party = parties[index];
        return _buildPartyTile(party, theme);
      },
    );
  }

  Widget _buildTrendingReels(ThemeData theme) {
    final reels = ReelService.getReels().take(4).toList();
    
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: reels.length,
        itemBuilder: (context, index) {
          final reel = reels[index];
          return Container(
            width: 150,
            margin: const EdgeInsets.only(right: AppConstants.smallPadding),
            child: _buildReelCard(reel, theme),
          );
        },
      ),
    );
  }

  Widget _buildPopularParties(ThemeData theme) {
    final parties = []; // TODO: Add getParties() method to PartyService
    
    return Column(
      children: parties.map((party) => _buildPartyTile(party, theme)).toList(),
    );
  }

  Widget _buildReelCard(Reel reel, ThemeData theme) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: theme.colorScheme.surfaceVariant,
              child: Icon(
                Icons.play_circle_outline,
                size: 40,
                color: theme.colorScheme.primary,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSongTile(Reel reel, ThemeData theme) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
        child: Icon(
          Icons.music_note,
          color: theme.colorScheme.primary,
        ),
      ),
      title: Text(
        reel.songTitle,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        reel.artist,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface.withOpacity(0.6),
        ),
      ),
      trailing: Icon(
        Icons.play_arrow,
        color: theme.colorScheme.primary,
      ),
      onTap: () {
        // Navigate to song details
      },
    );
  }

  Widget _buildPartyTile(Party party, ThemeData theme) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.smallPadding),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.secondary.withOpacity(0.1),
          child: Icon(
            Icons.party_mode,
            color: theme.colorScheme.secondary,
          ),
        ),
        title: Text(
          party.name,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${party.members.length} members • ${party.isPublic ? 'Public' : 'Private'}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: theme.colorScheme.onSurface.withOpacity(0.4),
        ),
        onTap: () {
          // Navigate to party lobby
        },
      ),
    );
  }
}

class MusicSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context, query);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return _buildRecentSearches(context);
    }
    return _buildSearchResults(context, query);
  }

  Widget _buildRecentSearches(BuildContext context) {
    final theme = Theme.of(context);
    final recentSearches = ['Pop Music', 'Hip Hop', 'Electronic', 'Rock', 'Jazz'];
    
    return ListView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      children: [
        Text(
          'Recent Searches',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        ...recentSearches.map((search) => ListTile(
          leading: Icon(
            Icons.history,
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
          title: Text(search),
          onTap: () {
            query = search;
            showResults(context);
          },
        )),
      ],
    );
  }

  Widget _buildSearchResults(BuildContext context, String searchQuery) {
    final theme = Theme.of(context);
    final reels = ReelService.getReels()
        .where((reel) => 
            reel.songTitle.toLowerCase().contains(searchQuery.toLowerCase()) ||
            reel.artist.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
    
    if (reels.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Text(
              'No results found for "$searchQuery"',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: reels.length,
      itemBuilder: (context, index) {
        final reel = reels[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
            child: Icon(
              Icons.music_note,
              color: theme.colorScheme.primary,
            ),
          ),
          title: Text(
            reel.songTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            reel.artist,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          trailing: Icon(
            Icons.play_arrow,
            color: theme.colorScheme.primary,
          ),
          onTap: () {
            close(context, reel.songTitle);
          },
        );
      },
    );
  }
}