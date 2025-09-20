import 'dart:developer' as developer;
import '../models/user.dart';
import '../models/reel.dart';
import '../models/comment.dart';
import '../models/party.dart';

class DummyDataService {
  static final DummyDataService _instance = DummyDataService._internal();
  factory DummyDataService() => _instance;
  DummyDataService._internal();

  // Dummy users
  final List<User> _users = [
    User(
      id: '1',
      username: 'musiclover23',
      displayName: 'Alex Johnson',
      profileImageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
      bio: 'Music producer & DJ 🎵',
      followersCount: 12500,
      followingCount: 890,
      reelsCount: 45,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
    ),
    User(
      id: '2',
      username: 'beatmaker_pro',
      displayName: 'Sarah Chen',
      profileImageUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
      bio: 'Creating beats that move your soul 🎶',
      followersCount: 8900,
      followingCount: 456,
      reelsCount: 32,
      isVerified: false,
      createdAt: DateTime.now().subtract(const Duration(days: 200)),
    ),
    User(
      id: '3',
      username: 'vibes_only',
      displayName: 'Marcus Williams',
      profileImageUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
      bio: 'Hip-hop artist from the streets 🎤',
      followersCount: 15600,
      followingCount: 234,
      reelsCount: 78,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 500)),
    ),
    User(
      id: '4',
      username: 'indie_queen',
      displayName: 'Emma Rodriguez',
      profileImageUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
      bio: 'Indie pop singer-songwriter ✨',
      followersCount: 6700,
      followingCount: 567,
      reelsCount: 28,
      isVerified: false,
      createdAt: DateTime.now().subtract(const Duration(days: 150)),
    ),
  ];

  // Dummy comments
  final List<Comment> _comments = [
    Comment(
      id: '1',
      reelId: '1',
      user: _users[1],
      content: 'This beat is absolutely fire! 🔥',
      likesCount: 23,
      isLiked: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    Comment(
      id: '2',
      reelId: '1',
      user: _users[2],
      content: 'Can\'t stop listening to this!',
      likesCount: 15,
      isLiked: true,
      createdAt: DateTime.now().subtract(const Duration(minutes: 12)),
    ),
    Comment(
      id: '3',
      reelId: '1',
      user: _users[3],
      content: 'The production quality is insane!',
      likesCount: 8,
      isLiked: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
    ),
  ];

  // Dummy reels
  final List<Reel> _reels = [
    Reel(
      id: '1',
      creator: _users[0],
      title: 'Late Night Vibes',
      description: 'Perfect for those 3 AM sessions',
      audioUrl: 'https://www.soundjay.com/misc/sounds/bell-ringing-05.wav',
      videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=600&fit=crop',
      lyrics: 'Late night, city lights\nFeeling the rhythm in my soul\nThis is where the magic happens',
      artist: 'Alex Johnson',
      songTitle: 'Midnight Dreams',
      duration: const Duration(minutes: 3, seconds: 45),
      likesCount: 1250,
      commentsCount: 89,
      sharesCount: 156,
      isLiked: false,
      isBookmarked: false,
      hashtags: ['#latenight', '#vibes', '#music', '#chill'],
      comments: _comments,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Reel(
      id: '2',
      creator: _users[1],
      title: 'Summer Energy',
      description: 'Bringing the heat this summer!',
      audioUrl: 'https://www.soundjay.com/misc/sounds/bell-ringing-05.wav',
      videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_2mb.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=400&h=600&fit=crop',
      lyrics: 'Summer days, summer nights\nDancing under neon lights\nFeel the energy rise',
      artist: 'Sarah Chen',
      songTitle: 'Electric Summer',
      duration: const Duration(minutes: 2, seconds: 30),
      likesCount: 890,
      commentsCount: 45,
      sharesCount: 78,
      isLiked: true,
      isBookmarked: true,
      hashtags: ['#summer', '#energy', '#dance', '#electric'],
      comments: [],
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Reel(
      id: '3',
      creator: _users[2],
      title: 'Street Poetry',
      description: 'Real talk from the heart',
      audioUrl: 'https://www.soundjay.com/misc/sounds/bell-ringing-05.wav',
      videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_5mb.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=400&h=600&fit=crop',
      lyrics: 'From the streets to the stage\nEvery word I write is real\nThis is my story, this is my truth',
      artist: 'Marcus Williams',
      songTitle: 'Urban Legends',
      duration: const Duration(minutes: 4, seconds: 12),
      likesCount: 2100,
      commentsCount: 134,
      sharesCount: 289,
      isLiked: false,
      isBookmarked: false,
      hashtags: ['#hiphop', '#street', '#poetry', '#real'],
      comments: [],
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    Reel(
      id: '4',
      creator: _users[3],
      title: 'Indie Dreams',
      description: 'Dreamy melodies for your soul',
      audioUrl: 'https://www.soundjay.com/misc/sounds/bell-ringing-05.wav',
      videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
      thumbnailUrl: 'https://images.unsplash.com/photo-1516280440614-37939bbacd81?w=400&h=600&fit=crop',
      lyrics: 'In my dreams I see you\nFloating through the clouds\nIndie dreams, indie love',
      artist: 'Emma Rodriguez',
      songTitle: 'Cloud Nine',
      duration: const Duration(minutes: 3, seconds: 18),
      likesCount: 670,
      commentsCount: 32,
      sharesCount: 45,
      isLiked: true,
      isBookmarked: false,
      hashtags: ['#indie', '#dreams', '#melody', '#soul'],
      comments: [],
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
  ];

  // Dummy parties
  final List<Party> _parties = [
    Party(
      id: '1',
      name: 'Late Night Session',
      description: 'Chill vibes for the night owls',
      coverImageUrl: 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
      host: _users[0],
      type: PartyType.public,
      joinCode: 'LATE123',
      status: PartyStatus.playing,
      members: [
        PartyMember(
          user: _users[0],
          isHost: true,
          isOnline: true,
          joinedAt: DateTime.now().subtract(const Duration(minutes: 30)),
          currentPosition: const Duration(minutes: 2, seconds: 15),
        ),
        PartyMember(
          user: _users[1],
          isHost: false,
          isOnline: true,
          joinedAt: DateTime.now().subtract(const Duration(minutes: 25)),
          currentPosition: const Duration(minutes: 2, seconds: 15),
        ),
        PartyMember(
          user: _users[2],
          isHost: false,
          isOnline: false,
          joinedAt: DateTime.now().subtract(const Duration(minutes: 20)),
          currentPosition: const Duration(minutes: 2, seconds: 10),
        ),
      ],
      currentReel: _reels[0],
      currentPosition: const Duration(minutes: 2, seconds: 15),
      isPlaying: true,
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
      startedAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  // Getters
  List<User> get users => List.unmodifiable(_users);
  List<Reel> get reels => List.unmodifiable(_reels);
  List<Comment> get comments => List.unmodifiable(_comments);
  List<Party> get parties => List.unmodifiable(_parties);

  // Methods
  User? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      developer.log('User not found: $id', error: e);
      return null;
    }
  }

  Reel? getReelById(String id) {
    try {
      return _reels.firstWhere((reel) => reel.id == id);
    } catch (e) {
      developer.log('Reel not found: $id', error: e);
      return null;
    }
  }

  List<Comment> getCommentsByReelId(String reelId) {
    return _comments.where((comment) => comment.reelId == reelId).toList();
  }

  Party? getPartyById(String id) {
    try {
      return _parties.firstWhere((party) => party.id == id);
    } catch (e) {
      developer.log('Party not found: $id', error: e);
      return null;
    }
  }

  Party? getPartyByJoinCode(String joinCode) {
    try {
      return _parties.firstWhere((party) => party.joinCode == joinCode);
    } catch (e) {
      developer.log('Party not found with join code: $joinCode', error: e);
      return null;
    }
  }

  // Simulate API calls with delays
  Future<List<Reel>> getReels({int page = 0, int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final startIndex = page * limit;
    final endIndex = (startIndex + limit).clamp(0, _reels.length);
    return _reels.sublist(startIndex, endIndex);
  }

  Future<List<Party>> getActiveParties() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _parties.where((party) => party.status != PartyStatus.ended).toList();
  }

  Future<bool> likeReel(String reelId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final reelIndex = _reels.indexWhere((reel) => reel.id == reelId);
    if (reelIndex != -1) {
      final reel = _reels[reelIndex];
      _reels[reelIndex] = reel.copyWith(
        isLiked: !reel.isLiked,
        likesCount: reel.isLiked ? reel.likesCount - 1 : reel.likesCount + 1,
      );
      return true;
    }
    return false;
  }

  Future<bool> bookmarkReel(String reelId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final reelIndex = _reels.indexWhere((reel) => reel.id == reelId);
    if (reelIndex != -1) {
      final reel = _reels[reelIndex];
      _reels[reelIndex] = reel.copyWith(isBookmarked: !reel.isBookmarked);
      return true;
    }
    return false;
  }

  Future<Comment?> addComment(String reelId, String content, User user) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final comment = Comment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      reelId: reelId,
      user: user,
      content: content,
      likesCount: 0,
      isLiked: false,
      createdAt: DateTime.now(),
    );
    _comments.add(comment);
    
    // Update reel comment count
    final reelIndex = _reels.indexWhere((reel) => reel.id == reelId);
    if (reelIndex != -1) {
      final reel = _reels[reelIndex];
      _reels[reelIndex] = reel.copyWith(commentsCount: reel.commentsCount + 1);
    }
    
    return comment;
  }
}
