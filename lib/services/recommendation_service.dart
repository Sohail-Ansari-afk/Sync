import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/youtube_config.dart';
import '../models/reel.dart';

/// Service for providing personalized song recommendations using YouTube Data API v3
/// Based on official documentation: https://developers.google.com/youtube/v3/docs/search/list
class RecommendationService {
  static const String _baseUrl = 'https://www.googleapis.com/youtube/v3';
  static const String _apiKey = YoutubeConfig.apiKey;
  
  // Music category IDs for better recommendations
  static const Map<String, String> _musicCategories = {
    'pop': '10',      // Music
    'rock': '10',     // Music
    'hip_hop': '10',  // Music
    'electronic': '10', // Music
    'classical': '10', // Music
    'jazz': '10',     // Music
    'country': '10',  // Music
    'r&b': '10',      // Music
  };

  /// Get related videos based on a specific video ID
  /// Uses relatedToVideoId parameter as per official docs
  /// https://developers.google.com/youtube/v3/docs/search/list#relatedToVideoId
  static Future<List<Reel>> getRelatedVideos(String videoId, {int maxResults = 10}) async {
    try {
      final uri = Uri.parse('$_baseUrl/search').replace(queryParameters: {
        'part': 'snippet',
        'relatedToVideoId': videoId,
        'type': 'video',
        'videoCategoryId': '10', // Music category
        'maxResults': maxResults.toString(),
        'key': _apiKey,
      });

      final response = await http.get(uri);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseSearchResults(data);
      } else {
        print('Error fetching related videos: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Exception in getRelatedVideos: $e');
      return [];
    }
  }

  /// Get trending music videos
  /// Uses chart parameter as per official docs
  /// https://developers.google.com/youtube/v3/docs/videos/list#chart
  static Future<List<Reel>> getTrendingMusic({int maxResults = 20}) async {
    try {
      final uri = Uri.parse('$_baseUrl/videos').replace(queryParameters: {
        'part': 'snippet,statistics',
        'chart': 'mostPopular',
        'videoCategoryId': '10', // Music category
        'maxResults': maxResults.toString(),
        'regionCode': 'US', // Can be made configurable
        'key': _apiKey,
      });

      final response = await http.get(uri);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseVideoResults(data);
      } else {
        print('Error fetching trending music: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Exception in getTrendingMusic: $e');
      return [];
    }
  }

  /// Get music recommendations by category
  /// Uses search parameters as per official docs
  /// https://developers.google.com/youtube/v3/docs/search/list#parameters
  static Future<List<Reel>> getRecommendationsByCategory(
    String category, {
    int maxResults = 15,
    String? pageToken,
  }) async {
    try {
      final queryParams = <String, String>{
        'part': 'snippet',
        'type': 'video',
        'videoCategoryId': '10', // Music category
        'maxResults': maxResults.toString(),
        'key': _apiKey,
      };

      // Add category-specific search terms
      switch (category.toLowerCase()) {
        case 'pop':
          queryParams['q'] = 'pop music 2024';
          break;
        case 'rock':
          queryParams['q'] = 'rock music 2024';
          break;
        case 'hip_hop':
          queryParams['q'] = 'hip hop rap 2024';
          break;
        case 'electronic':
          queryParams['q'] = 'electronic dance music 2024';
          break;
        case 'classical':
          queryParams['q'] = 'classical music';
          break;
        case 'jazz':
          queryParams['q'] = 'jazz music';
          break;
        case 'country':
          queryParams['q'] = 'country music 2024';
          break;
        case 'r&b':
          queryParams['q'] = 'R&B soul music 2024';
          break;
        default:
          queryParams['q'] = 'music 2024';
      }

      // Add pagination token if provided
      if (pageToken != null && pageToken.isNotEmpty) {
        queryParams['pageToken'] = pageToken;
      }

      final uri = Uri.parse('$_baseUrl/search').replace(queryParameters: queryParams);
      final response = await http.get(uri);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseSearchResults(data);
      } else {
        print('Error fetching category recommendations: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Exception in getRecommendationsByCategory: $e');
      return [];
    }
  }

  /// Get personalized recommendations based on user's listening history
  /// Combines multiple recommendation strategies
  static Future<List<Reel>> getPersonalizedRecommendations({
    List<String>? likedVideoIds,
    List<String>? watchedVideoIds,
    String? preferredCategory,
    int maxResults = 20,
  }) async {
    try {
      List<Reel> recommendations = [];

      // Strategy 1: Get related videos from liked content
      if (likedVideoIds != null && likedVideoIds.isNotEmpty) {
        for (final videoId in likedVideoIds.take(3)) { // Limit to avoid quota issues
          final related = await getRelatedVideos(videoId, maxResults: 5);
          recommendations.addAll(related);
        }
      }

      // Strategy 2: Get trending music if no personal history
      if (recommendations.isEmpty) {
        final trending = await getTrendingMusic(maxResults: 10);
        recommendations.addAll(trending);
      }

      // Strategy 3: Add category-based recommendations
      if (preferredCategory != null) {
        final categoryRecs = await getRecommendationsByCategory(
          preferredCategory,
          maxResults: 10,
        );
        recommendations.addAll(categoryRecs);
      }

      // Remove duplicates and limit results
      final uniqueRecommendations = <String, Reel>{};
      for (final reel in recommendations) {
        uniqueRecommendations[reel.id] = reel;
      }

      return uniqueRecommendations.values.take(maxResults).toList();
    } catch (e) {
      print('Exception in getPersonalizedRecommendations: $e');
      return [];
    }
  }

  /// Get music videos by search query with pagination
  /// Uses pageToken for pagination as per official docs
  /// https://developers.google.com/youtube/v3/docs/search/list#pageToken
  static Future<Map<String, dynamic>> searchMusicVideos(
    String query, {
    int maxResults = 20,
    String? pageToken,
  }) async {
    try {
      final queryParams = <String, String>{
        'part': 'snippet',
        'q': query,
        'type': 'video',
        'videoCategoryId': '10', // Music category
        'maxResults': maxResults.toString(),
        'key': _apiKey,
      };

      if (pageToken != null && pageToken.isNotEmpty) {
        queryParams['pageToken'] = pageToken;
      }

      final uri = Uri.parse('$_baseUrl/search').replace(queryParameters: queryParams);
      final response = await http.get(uri);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'videos': _parseSearchResults(data),
          'nextPageToken': data['nextPageToken'],
          'prevPageToken': data['prevPageToken'],
        };
      } else {
        print('Error searching music videos: ${response.statusCode}');
        return {'videos': <Reel>[], 'nextPageToken': null, 'prevPageToken': null};
      }
    } catch (e) {
      print('Exception in searchMusicVideos: $e');
      return {'videos': <Reel>[], 'nextPageToken': null, 'prevPageToken': null};
    }
  }

  /// Get video categories for music
  /// Uses videoCategories endpoint as per official docs
  /// https://developers.google.com/youtube/v3/docs/videos/list#videoCategories
  static Future<List<Map<String, String>>> getMusicCategories() async {
    try {
      final uri = Uri.parse('$_baseUrl/videoCategories').replace(queryParameters: {
        'part': 'snippet',
        'regionCode': 'US',
        'key': _apiKey,
      });

      final response = await http.get(uri);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final categories = <Map<String, String>>[];
        
        for (final item in data['items']) {
          if (item['snippet']['assignable'] == true) {
            categories.add({
              'id': item['id'],
              'title': item['snippet']['title'],
            });
          }
        }
        
        return categories;
      } else {
        print('Error fetching video categories: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Exception in getMusicCategories: $e');
      return [];
    }
  }

  /// Parse search results from YouTube API response
  static List<Reel> _parseSearchResults(Map<String, dynamic> data) {
    final reels = <Reel>[];
    
    for (final item in data['items'] ?? []) {
      try {
        final snippet = item['snippet'];
        final videoId = item['id']['videoId'];
        
        final reel = Reel(
          id: videoId,
          videoUrl: 'https://www.youtube.com/watch?v=$videoId',
          thumbnailUrl: snippet['thumbnails']['high']['url'] ?? 
                       snippet['thumbnails']['medium']['url'] ?? 
                       snippet['thumbnails']['default']['url'],
          title: snippet['title'] ?? 'Unknown Title',
          artist: _extractArtistFromTitle(snippet['title'] ?? ''),
          songTitle: snippet['title'] ?? 'Unknown Song',
          albumArtUrl: snippet['thumbnails']['high']['url'] ?? 
                      snippet['thumbnails']['medium']['url'] ?? 
                      snippet['thumbnails']['default']['url'],
          duration: 0, // Will be fetched separately if needed
          likeCount: 0, // Will be fetched separately if needed
          commentCount: 0,
          shareCount: 0,
          isLiked: false,
          isBookmarked: false,
          description: snippet['description'] ?? '',
          hashtags: _extractHashtags(snippet['description'] ?? ''),
          createdAt: DateTime.parse(snippet['publishedAt']),
          creatorId: snippet['channelId'],
          creatorName: snippet['channelTitle'] ?? 'Unknown Artist',
          creatorAvatarUrl: snippet['thumbnails']['high']['url'] ?? 
                           snippet['thumbnails']['medium']['url'] ?? 
                           snippet['thumbnails']['default']['url'],
        );
        
        reels.add(reel);
      } catch (e) {
        print('Error parsing search result: $e');
      }
    }
    
    return reels;
  }

  /// Parse video results from YouTube API response
  static List<Reel> _parseVideoResults(Map<String, dynamic> data) {
    final reels = <Reel>[];
    
    for (final item in data['items'] ?? []) {
      try {
        final snippet = item['snippet'];
        final statistics = item['statistics'] ?? {};
        final videoId = item['id'];
        
        final reel = Reel(
          id: videoId,
          videoUrl: 'https://www.youtube.com/watch?v=$videoId',
          thumbnailUrl: snippet['thumbnails']['high']['url'] ?? 
                       snippet['thumbnails']['medium']['url'] ?? 
                       snippet['thumbnails']['default']['url'],
          title: snippet['title'] ?? 'Unknown Title',
          artist: _extractArtistFromTitle(snippet['title'] ?? ''),
          songTitle: snippet['title'] ?? 'Unknown Song',
          albumArtUrl: snippet['thumbnails']['high']['url'] ?? 
                      snippet['thumbnails']['medium']['url'] ?? 
                      snippet['thumbnails']['default']['url'],
          duration: 0, // Will be fetched separately if needed
          likeCount: int.tryParse(statistics['likeCount']?.toString() ?? '0') ?? 0,
          commentCount: int.tryParse(statistics['commentCount']?.toString() ?? '0') ?? 0,
          shareCount: 0,
          isLiked: false,
          isBookmarked: false,
          description: snippet['description'] ?? '',
          hashtags: _extractHashtags(snippet['description'] ?? ''),
          createdAt: DateTime.parse(snippet['publishedAt']),
          creatorId: snippet['channelId'],
          creatorName: snippet['channelTitle'] ?? 'Unknown Artist',
          creatorAvatarUrl: snippet['thumbnails']['high']['url'] ?? 
                           snippet['thumbnails']['medium']['url'] ?? 
                           snippet['thumbnails']['default']['url'],
        );
        
        reels.add(reel);
      } catch (e) {
        print('Error parsing video result: $e');
      }
    }
    
    return reels;
  }

  /// Extract artist name from video title
  static String _extractArtistFromTitle(String title) {
    // Common patterns for music video titles
    final patterns = [
      RegExp(r'^(.+?)\s*[-–—]\s*(.+)$'), // "Artist - Song"
      RegExp(r'^(.+?)\s*:\s*(.+)$'),     // "Artist: Song"
      RegExp(r'^(.+?)\s*\|(.+)$'),       // "Artist | Song"
    ];
    
    for (final pattern in patterns) {
      final match = pattern.firstMatch(title);
      if (match != null) {
        return match.group(1)?.trim() ?? 'Unknown Artist';
      }
    }
    
    return 'Unknown Artist';
  }

  /// Extract hashtags from description
  static List<String> _extractHashtags(String description) {
    final hashtagPattern = RegExp(r'#(\w+)');
    final matches = hashtagPattern.allMatches(description);
    return matches.map((match) => match.group(1) ?? '').toList();
  }
}
