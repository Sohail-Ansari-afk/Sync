import 'package:flutter/material.dart';
import '../../services/reel_service.dart';
import '../../models/reel.dart';
import '../widgets/reel_card.dart';

/// Screen for discovering new music through recommendations and categories
/// Integrates with the new RecommendationService for enhanced music discovery
class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  List<Reel> _trendingReels = [];
  List<Reel> _personalizedReels = [];
  List<Map<String, String>> _categories = [];
  bool _isLoading = true;
  String _selectedCategory = 'pop';

  final List<String> _categoryTabs = [
    'Trending',
    'Pop',
    'Rock',
    'Hip Hop',
    'Electronic',
    'Classical',
    'Jazz',
    'Country',
    'R&B',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categoryTabs.length, vsync: this);
    _loadInitialData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Load trending music
      final trending = await ReelService.getTrendingMusic(maxResults: 20);
      
      // Load personalized recommendations (you can enhance this with user preferences)
      final personalized = await ReelService.getPersonalizedRecommendations(
        maxResults: 20,
        preferredCategory: _selectedCategory,
      );

      // Load music categories
      final categories = await ReelService.getMusicCategories();

      if (mounted) {
        setState(() {
          _trendingReels = trending;
          _personalizedReels = personalized;
          _categories = categories;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading initial data: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadCategoryContent(String category) async {
    if (category == 'Trending') {
      return; // Already loaded
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final categoryReels = await ReelService.getRecommendationsByCategory(
        category.toLowerCase().replaceAll(' ', '_'),
        maxResults: 20,
      );

      if (mounted) {
        setState(() {
          _personalizedReels = categoryReels;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading category content: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Discover Music',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Theme.of(context).primaryColor,
          labelColor: Theme.of(context).primaryColor,
          unselectedLabelColor: Colors.grey,
          onTap: (index) {
            final category = _categoryTabs[index];
            if (category != 'Trending') {
              _loadCategoryContent(category);
            }
          },
          tabs: _categoryTabs.map((category) => Tab(text: category)).toList(),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : TabBarView(
              controller: _tabController,
              children: _categoryTabs.map((category) {
                return _buildCategoryContent(category);
              }).toList(),
            ),
    );
  }

  Widget _buildCategoryContent(String category) {
    List<Reel> reelsToShow;
    
    if (category == 'Trending') {
      reelsToShow = _trendingReels;
    } else {
      reelsToShow = _personalizedReels;
    }

    if (reelsToShow.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.music_off,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No music found for $category',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try refreshing or check your internet connection',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (category == 'Trending') {
                  _loadInitialData();
                } else {
                  _loadCategoryContent(category);
                }
              },
              child: const Text('Refresh'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        if (category == 'Trending') {
          await _loadInitialData();
        } else {
          await _loadCategoryContent(category);
        }
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reelsToShow.length,
        itemBuilder: (context, index) {
          final reel = reelsToShow[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ReelCard(
              reel: reel,
              onLike: () => _handleLike(reel),
              onBookmark: () => _handleBookmark(reel),
              onShare: () => _handleShare(reel),
              onTap: () => _handleReelTap(reel),
            ),
          );
        },
      ),
    );
  }

  void _handleLike(Reel reel) {
    // Implement like functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Liked: ${reel.title}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleBookmark(Reel reel) {
    // Implement bookmark functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Bookmarked: ${reel.title}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleShare(Reel reel) {
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Shared: ${reel.title}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleReelTap(Reel reel) {
    // Navigate to reel detail or play the video
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Playing: ${reel.title}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
