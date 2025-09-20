class Reel {
  final String id;
  final String videoUrl;
  final String thumbnailUrl;
  final String title;
  final String artist;
  final String songTitle;
  final String albumArtUrl;
  final int duration; // in seconds
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final bool isBookmarked;
  final String description;
  final List<String> hashtags;
  final DateTime createdAt;
  final String creatorId;
  final String creatorName;
  final String creatorAvatarUrl;
  final String? youtubeVideoId;

  const Reel({
    required this.id,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.title,
    required this.artist,
    required this.songTitle,
    required this.albumArtUrl,
    required this.duration,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    required this.isLiked,
    required this.isBookmarked,
    required this.description,
    required this.hashtags,
    required this.createdAt,
    required this.creatorId,
    required this.creatorName,
    required this.creatorAvatarUrl,
    this.youtubeVideoId,
  });

  Reel copyWith({
    String? id,
    String? videoUrl,
    String? thumbnailUrl,
    String? title,
    String? artist,
    String? songTitle,
    String? albumArtUrl,
    int? duration,
    int? likeCount,
    int? commentCount,
    int? shareCount,
    bool? isLiked,
    bool? isBookmarked,
    String? description,
    List<String>? hashtags,
    DateTime? createdAt,
    String? creatorId,
    String? creatorName,
    String? creatorAvatarUrl,
    String? youtubeVideoId,
  }) {
    return Reel(
      id: id ?? this.id,
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      songTitle: songTitle ?? this.songTitle,
      albumArtUrl: albumArtUrl ?? this.albumArtUrl,
      duration: duration ?? this.duration,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      shareCount: shareCount ?? this.shareCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      description: description ?? this.description,
      hashtags: hashtags ?? this.hashtags,
      createdAt: createdAt ?? this.createdAt,
      creatorId: creatorId ?? this.creatorId,
      creatorName: creatorName ?? this.creatorName,
      creatorAvatarUrl: creatorAvatarUrl ?? this.creatorAvatarUrl,
      youtubeVideoId: youtubeVideoId ?? this.youtubeVideoId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Reel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}