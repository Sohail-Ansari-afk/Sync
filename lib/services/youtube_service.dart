import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/youtube_config.dart';

// Implements calls per official YouTube Data API v3 docs:
// https://developers.google.com/youtube/v3/docs/search/list
class YoutubeService {
  static const String _baseUrl = 'https://www.googleapis.com/youtube/v3';

  static Future<({List<Map<String, String>> items, String? nextPageToken})> searchMusicReels({
    String query = 'music trending',
    int maxResults = 5,
    String? pageToken,
  }) async {
    final uri = Uri.parse('$_baseUrl/search').replace(queryParameters: {
      'key': YoutubeConfig.apiKey,
      'part': 'snippet',
      'q': query,
      'type': 'video',
      'videoCategoryId': '10', // Music
      'maxResults': '$maxResults',
      'order': 'viewCount',
      if (pageToken != null) 'pageToken': pageToken,
    });

    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('YouTube API error: ${response.statusCode}');
    }

    final data = json.decode(response.body) as Map<String, dynamic>;
    final items = (data['items'] as List<dynamic>).cast<Map<String, dynamic>>();
    final mapped = items.map((item) {
      final id = item['id'] as Map<String, dynamic>;
      final snippet = item['snippet'] as Map<String, dynamic>;
      return {
        'videoId': id['videoId'] as String,
        'title': snippet['title'] as String,
        'channelTitle': snippet['channelTitle'] as String,
        'thumbnail': ((snippet['thumbnails'] as Map<String, dynamic>)['high']
            as Map<String, dynamic>)['url'] as String,
      };
    }).toList();
    return (items: mapped, nextPageToken: data['nextPageToken'] as String?);
  }

  // Implements: https://developers.google.com/youtube/v3/docs/search/list#relatedToVideoId
  static Future<({List<Map<String, String>> items, String? nextPageToken})> searchRelated({
    required String relatedToVideoId,
    int maxResults = 5,
    String? pageToken,
  }) async {
    final uri = Uri.parse('$_baseUrl/search').replace(queryParameters: {
      'key': YoutubeConfig.apiKey,
      'part': 'snippet',
      'type': 'video',
      'relatedToVideoId': relatedToVideoId,
      'maxResults': '$maxResults',
      if (pageToken != null) 'pageToken': pageToken,
    });

    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('YouTube API error: ${response.statusCode}');
    }

    final data = json.decode(response.body) as Map<String, dynamic>;
    final items = (data['items'] as List<dynamic>).cast<Map<String, dynamic>>();
    final mapped = items.map((item) {
      final id = item['id'] as Map<String, dynamic>;
      final snippet = item['snippet'] as Map<String, dynamic>;
      return {
        'videoId': id['videoId'] as String,
        'title': snippet['title'] as String,
        'channelTitle': snippet['channelTitle'] as String,
        'thumbnail': ((snippet['thumbnails'] as Map<String, dynamic>)['high']
            as Map<String, dynamic>)['url'] as String,
      };
    }).toList();
    return (items: mapped, nextPageToken: data['nextPageToken'] as String?);
  }
}


