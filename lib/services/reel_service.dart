import '../models/reel.dart';
import 'youtube_service.dart';
import 'recommendation_service.dart';

class ReelService {
  // Removed dummy reels used for testing; the app now sources items from YouTube only.
  static final List<Reel> _dummyReels = const [];

  static List<Reel> getReels() {
    return const [];
  }

  static String? _ytNextPageToken;
  static String? _relatedNextPageToken;
  static String? _lastSeedVideoId;

  static Future<List<Reel>> getYoutubeReels({String query = 'music trending'}) async {
    try {
      // Use the new recommendation service for better music discovery
      if (query == 'music trending') {
        // Get trending music using the recommendation service
        final trendingReels = await RecommendationService.getTrendingMusic(maxResults: 10);
        if (trendingReels.isNotEmpty) {
          return trendingReels;
        }
      }
      
      // Fallback to original YouTube service
      final res = await YoutubeService.searchMusicReels(query: query, maxResults: 5, pageToken: _ytNextPageToken);
      _ytNextPageToken = res.nextPageToken;
      return res.items.map((m) {
        final videoId = m['videoId']!;
        return Reel(
          id: 'yt_$videoId',
          videoUrl: 'https://www.youtube.com/watch?v=$videoId',
          thumbnailUrl: m['thumbnail']!,
          title: m['title']!,
          artist: m['channelTitle']!,
          songTitle: m['title']!,
          albumArtUrl: m['thumbnail']!,
          duration: 0,
          likeCount: 0,
          commentCount: 0,
          shareCount: 0,
          isLiked: false,
          isBookmarked: false,
          description: m['title']!,
          hashtags: const [],
          createdAt: DateTime.now(),
          creatorId: 'youtube',
          creatorName: m['channelTitle']!,
          creatorAvatarUrl: m['thumbnail']!,
          youtubeVideoId: videoId,
        );
      }).toList();
    } catch (_) {
      // Gracefully return empty on API errors to avoid breaking the feed
      return [];
    }
  }

  static Future<List<Reel>> getRelatedReels({required String seedVideoId}) async {
    try {
      if (_lastSeedVideoId != seedVideoId) {
        _relatedNextPageToken = null; // reset when seed changes
        _lastSeedVideoId = seedVideoId;
      }
      
      // Use the new recommendation service for better related content
      final relatedReels = await RecommendationService.getRelatedVideos(seedVideoId, maxResults: 10);
      if (relatedReels.isNotEmpty) {
        return relatedReels;
      }
      
      // Fallback to original YouTube service
      final res = await YoutubeService.searchRelated(
        relatedToVideoId: seedVideoId,
        maxResults: 5,
        pageToken: _relatedNextPageToken,
      );
      _relatedNextPageToken = res.nextPageToken;
      return res.items.map((m) {
        final videoId = m['videoId']!;
        return Reel(
          id: 'yt_$videoId',
          videoUrl: 'https://www.youtube.com/watch?v=$videoId',
          thumbnailUrl: m['thumbnail']!,
          title: m['title']!,
          artist: m['channelTitle']!,
          songTitle: m['title']!,
          albumArtUrl: m['thumbnail']!,
          duration: 0,
          likeCount: 0,
          commentCount: 0,
          shareCount: 0,
          isLiked: false,
          isBookmarked: false,
          description: m['title']!,
          hashtags: const [],
          createdAt: DateTime.now(),
          creatorId: 'youtube',
          creatorName: m['channelTitle']!,
          creatorAvatarUrl: m['thumbnail']!,
          youtubeVideoId: videoId,
        );
      }).toList();
    } catch (_) {
      // On API errors, return empty so the UI can stop showing the loader
      return [];
    }
  }

  static Reel? getReelById(String id) {
    try {
      return _dummyReels.firstWhere((reel) => reel.id == id);
    } catch (e) {
      return null;
    }
  }

  static Reel toggleLike(String reelId) {
    final index = _dummyReels.indexWhere((reel) => reel.id == reelId);
    if (index != -1) {
      final reel = _dummyReels[index];
      final newLikeCount = reel.isLiked ? reel.likeCount - 1 : reel.likeCount + 1;
      _dummyReels[index] = reel.copyWith(
        isLiked: !reel.isLiked,
        likeCount: newLikeCount,
      );
      return _dummyReels[index];
    }
    throw Exception('Reel not found');
  }

  static Reel toggleBookmark(String reelId) {
    final index = _dummyReels.indexWhere((reel) => reel.id == reelId);
    if (index != -1) {
      final reel = _dummyReels[index];
      _dummyReels[index] = reel.copyWith(
        isBookmarked: !reel.isBookmarked,
      );
      return _dummyReels[index];
    }
    throw Exception('Reel not found');
  }

  static Reel incrementShare(String reelId) {
    final index = _dummyReels.indexWhere((reel) => reel.id == reelId);
    if (index != -1) {
      final reel = _dummyReels[index];
      _dummyReels[index] = reel.copyWith(
        shareCount: reel.shareCount + 1,
      );
      return _dummyReels[index];
    }
    throw Exception('Reel not found');
  }

  /// Get personalized recommendations based on user preferences
  static Future<List<Reel>> getPersonalizedRecommendations({
    List<String>? likedVideoIds,
    List<String>? watchedVideoIds,
    String? preferredCategory,
    int maxResults = 20,
  }) async {
    try {
      return await RecommendationService.getPersonalizedRecommendations(
        likedVideoIds: likedVideoIds,
        watchedVideoIds: watchedVideoIds,
        preferredCategory: preferredCategory,
        maxResults: maxResults,
      );
    } catch (e) {
      print('Error getting personalized recommendations: $e');
      return [];
    }
  }

  /// Get music recommendations by category
  static Future<List<Reel>> getRecommendationsByCategory(
    String category, {
    int maxResults = 15,
    String? pageToken,
  }) async {
    try {
      return await RecommendationService.getRecommendationsByCategory(
        category,
        maxResults: maxResults,
        pageToken: pageToken,
      );
    } catch (e) {
      print('Error getting category recommendations: $e');
      return [];
    }
  }

  /// Search for music videos with pagination
  static Future<Map<String, dynamic>> searchMusicVideos(
    String query, {
    int maxResults = 20,
    String? pageToken,
  }) async {
    try {
      return await RecommendationService.searchMusicVideos(
        query,
        maxResults: maxResults,
        pageToken: pageToken,
      );
    } catch (e) {
      print('Error searching music videos: $e');
      return {'videos': <Reel>[], 'nextPageToken': null, 'prevPageToken': null};
    }
  }

  /// Get trending music videos
  static Future<List<Reel>> getTrendingMusic({int maxResults = 20}) async {
    try {
      return await RecommendationService.getTrendingMusic(maxResults: maxResults);
    } catch (e) {
      print('Error getting trending music: $e');
      return [];
    }
  }

  /// Get music categories
  static Future<List<Map<String, String>>> getMusicCategories() async {
    try {
      return await RecommendationService.getMusicCategories();
    } catch (e) {
      print('Error getting music categories: $e');
      return [];
    }
  }
}
