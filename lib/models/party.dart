import 'reel.dart';

class Party {
  final String id;
  final String name;
  final String code;
  final String? joinCode;
  final bool isPublic;
  final String hostId;
  final String hostName;
  final String hostAvatarUrl;
  final String? coverImageUrl;
  final DateTime createdAt;
  final List<PartyMember> members;
  final PartyStatus status;
  final String? currentTrackId;
  final String? currentSong;
  final double currentPosition;
  final bool isPlaying;
  final double masterVolume;
  final PartyHost host;
  final Reel? currentReel;

  const Party({
    required this.id,
    required this.name,
    required this.code,
    this.joinCode,
    required this.isPublic,
    required this.hostId,
    required this.hostName,
    required this.hostAvatarUrl,
    this.coverImageUrl,
    required this.createdAt,
    required this.members,
    required this.status,
    this.currentTrackId,
    this.currentSong,
    required this.currentPosition,
    required this.isPlaying,
    required this.masterVolume,
    required this.host,
    this.currentReel,
  });

  Party copyWith({
    String? id,
    String? name,
    String? code,
    String? joinCode,
    bool? isPublic,
    String? hostId,
    String? hostName,
    String? hostAvatarUrl,
    String? coverImageUrl,
    DateTime? createdAt,
    List<PartyMember>? members,
    PartyStatus? status,
    String? currentTrackId,
    String? currentSong,
    double? currentPosition,
    bool? isPlaying,
    double? masterVolume,
    PartyHost? host,
    Reel? currentReel,
  }) {
    return Party(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      joinCode: joinCode ?? this.joinCode,
      isPublic: isPublic ?? this.isPublic,
      hostId: hostId ?? this.hostId,
      hostName: hostName ?? this.hostName,
      hostAvatarUrl: hostAvatarUrl ?? this.hostAvatarUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      createdAt: createdAt ?? this.createdAt,
      members: members ?? this.members,
      status: status ?? this.status,
      currentTrackId: currentTrackId ?? this.currentTrackId,
      currentSong: currentSong ?? this.currentSong,
      currentPosition: currentPosition ?? this.currentPosition,
      isPlaying: isPlaying ?? this.isPlaying,
      masterVolume: masterVolume ?? this.masterVolume,
      host: host ?? this.host,
      currentReel: currentReel ?? this.currentReel,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Party && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class PartyMember {
  final String userId;
  final String userName;
  final String userAvatarUrl;
  final bool isOnline;
  final bool isHost;
  final double individualVolume;
  final SyncStatus syncStatus;
  final DateTime joinedAt;

  const PartyMember({
    required this.userId,
    required this.userName,
    required this.userAvatarUrl,
    required this.isOnline,
    required this.isHost,
    required this.individualVolume,
    required this.syncStatus,
    required this.joinedAt,
  });

  PartyMember copyWith({
    String? userId,
    String? userName,
    String? userAvatarUrl,
    bool? isOnline,
    bool? isHost,
    double? individualVolume,
    SyncStatus? syncStatus,
    DateTime? joinedAt,
  }) {
    return PartyMember(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatarUrl: userAvatarUrl ?? this.userAvatarUrl,
      isOnline: isOnline ?? this.isOnline,
      isHost: isHost ?? this.isHost,
      individualVolume: individualVolume ?? this.individualVolume,
      syncStatus: syncStatus ?? this.syncStatus,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PartyMember && other.userId == userId;
  }

  @override
  int get hashCode => userId.hashCode;
}

class ChatMessage {
  final String id;
  final String userId;
  final String userName;
  final String userAvatarUrl;
  final String message;
  final MessageType type;
  final DateTime timestamp;

  const ChatMessage({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatarUrl,
    required this.message,
    required this.type,
    required this.timestamp,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChatMessage && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

enum PartyStatus {
  waiting,
  playing,
  paused,
  ended,
}

enum SyncStatus {
  synced,
  syncing,
  outOfSync,
}

enum MessageType {
  text,
  emoji,
  system,
}

class PartyHost {
  final String id;
  final String displayName;
  final String avatarUrl;
  final bool isVerified;

  const PartyHost({
    required this.id,
    required this.displayName,
    required this.avatarUrl,
    required this.isVerified,
  });
}