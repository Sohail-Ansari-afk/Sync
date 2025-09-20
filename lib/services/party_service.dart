import 'dart:async';
import 'dart:math';
import '../models/party.dart';

class PartyService {
  static final StreamController<Party> _partyController = StreamController<Party>.broadcast();
  static final StreamController<List<ChatMessage>> _chatController = StreamController<List<ChatMessage>>.broadcast();
  
  static Party? _currentParty;
  static List<ChatMessage> _chatMessages = [];

  static Stream<Party> get partyStream => _partyController.stream;
  static Stream<List<ChatMessage>> get chatStream => _chatController.stream;

  static Party? get currentParty => _currentParty;

  static String generatePartyCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return String.fromCharCodes(
      Iterable.generate(6, (_) => chars.codeUnitAt(random.nextInt(chars.length))),
    );
  }

  static Future<Party> createParty({
    required String name,
    required bool isPublic,
    String? coverImageUrl,
  }) async {
    final partyCode = generatePartyCode();
    final hostId = 'current_user';
    
    final party = Party(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      code: partyCode,
      isPublic: isPublic,
      hostId: hostId,
      hostName: 'You',
      hostAvatarUrl: 'https://picsum.photos/100/100?random=14',
      coverImageUrl: coverImageUrl,
      createdAt: DateTime.now(),
      members: [
        PartyMember(
          userId: hostId,
          userName: 'You',
          userAvatarUrl: 'https://picsum.photos/100/100?random=14',
          isOnline: true,
          isHost: true,
          individualVolume: 1.0,
          syncStatus: SyncStatus.synced,
          joinedAt: DateTime.now(),
        ),
      ],
      status: PartyStatus.waiting,
      currentPosition: 0.0,
      isPlaying: false,
      masterVolume: 0.8,
      host: PartyHost(
        id: hostId,
        displayName: 'You',
        avatarUrl: 'https://picsum.photos/100/100?random=14',
        isVerified: false,
      ),
      joinCode: partyCode,
      currentSong: null,
      currentReel: null,
    );

    _currentParty = party;
    _partyController.add(party);
    
    // Add welcome message
    _addSystemMessage('Party "${party.name}" created! Share the code: ${party.code}');
    
    return party;
  }

  static Future<Party?> joinParty(String partyCode) async {
    // Simulate finding party by code
    if (partyCode == 'ABC123') {
      final party = Party(
        id: 'existing_party',
        name: 'Epic Music Session',
        code: partyCode,
        isPublic: true,
        hostId: 'host_user',
        hostName: 'DJ Master',
        hostAvatarUrl: 'https://picsum.photos/100/100?random=15',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        members: [
          PartyMember(
            userId: 'host_user',
            userName: 'DJ Master',
            userAvatarUrl: 'https://picsum.photos/100/100?random=15',
            isOnline: true,
            isHost: true,
            individualVolume: 1.0,
            syncStatus: SyncStatus.synced,
            joinedAt: DateTime.now().subtract(const Duration(hours: 1)),
          ),
          PartyMember(
            userId: 'user2',
            userName: 'Music Fan',
            userAvatarUrl: 'https://picsum.photos/100/100?random=16',
            isOnline: true,
            isHost: false,
            individualVolume: 0.9,
            syncStatus: SyncStatus.synced,
            joinedAt: DateTime.now().subtract(const Duration(minutes: 30)),
          ),
        ],
        status: PartyStatus.playing,
        currentTrackId: 'track_1',
        currentPosition: 45.0,
        isPlaying: true,
        masterVolume: 0.8,
        host: PartyHost(
          id: 'host_user',
          displayName: 'DJ Master',
          avatarUrl: 'https://picsum.photos/100/100?random=15',
          isVerified: true,
        ),
        joinCode: partyCode,
        currentSong: null,
        currentReel: null,
      );

      // Add current user to party
      final updatedMembers = List<PartyMember>.from(party.members);
      updatedMembers.add(PartyMember(
        userId: 'current_user',
        userName: 'You',
        userAvatarUrl: 'https://picsum.photos/100/100?random=14',
        isOnline: true,
        isHost: false,
        individualVolume: 1.0,
        syncStatus: SyncStatus.syncing,
        joinedAt: DateTime.now(),
      ));

      final updatedParty = party.copyWith(members: updatedMembers);
      _currentParty = updatedParty;
      _partyController.add(updatedParty);
      
      _addSystemMessage('You joined the party!');
      
      return updatedParty;
    }
    return null;
  }

  static void addMember(PartyMember member) {
    if (_currentParty != null) {
      final updatedMembers = List<PartyMember>.from(_currentParty!.members);
      updatedMembers.add(member);
      
      final updatedParty = _currentParty!.copyWith(members: updatedMembers);
      _currentParty = updatedParty;
      _partyController.add(updatedParty);
      
      _addSystemMessage('${member.userName} joined the party!');
    }
  }

  static void removeMember(String userId) {
    if (_currentParty != null) {
      final updatedMembers = _currentParty!.members.where((m) => m.userId != userId).toList();
      
      final updatedParty = _currentParty!.copyWith(members: updatedMembers);
      _currentParty = updatedParty;
      _partyController.add(updatedParty);
    }
  }

  static void updateMemberStatus(String userId, bool isOnline, SyncStatus syncStatus) {
    if (_currentParty != null) {
      final updatedMembers = _currentParty!.members.map((member) {
        if (member.userId == userId) {
          return member.copyWith(isOnline: isOnline, syncStatus: syncStatus);
        }
        return member;
      }).toList();
      
      final updatedParty = _currentParty!.copyWith(members: updatedMembers);
      _currentParty = updatedParty;
      _partyController.add(updatedParty);
    }
  }

  static void updatePlaybackStatus({
    String? trackId,
    double? position,
    bool? isPlaying,
    double? volume,
  }) {
    if (_currentParty != null) {
      final updatedParty = _currentParty!.copyWith(
        currentTrackId: trackId ?? _currentParty!.currentTrackId,
        currentPosition: position ?? _currentParty!.currentPosition,
        isPlaying: isPlaying ?? _currentParty!.isPlaying,
        masterVolume: volume ?? _currentParty!.masterVolume,
      );
      
      _currentParty = updatedParty;
      _partyController.add(updatedParty);
    }
  }

  static void sendChatMessage(String message, MessageType type) {
    final chatMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'current_user',
      userName: 'You',
      userAvatarUrl: 'https://picsum.photos/100/100?random=14',
      message: message,
      type: type,
      timestamp: DateTime.now(),
    );

    _chatMessages.add(chatMessage);
    _chatController.add(List.from(_chatMessages));
  }

  static void _addSystemMessage(String message) {
    final systemMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'system',
      userName: 'System',
      userAvatarUrl: '',
      message: message,
      type: MessageType.system,
      timestamp: DateTime.now(),
    );

    _chatMessages.add(systemMessage);
    _chatController.add(List.from(_chatMessages));
  }

  static void leaveParty() {
    _currentParty = null;
    _chatMessages.clear();
    _partyController.add(Party(
      id: '',
      name: '',
      code: '',
      isPublic: true,
      hostId: '',
      hostName: '',
      hostAvatarUrl: '',
      createdAt: DateTime.now(),
      members: [],
      status: PartyStatus.ended,
      currentPosition: 0.0,
      isPlaying: false,
      masterVolume: 0.8,
      host: PartyHost(
        id: '',
        displayName: '',
        avatarUrl: '',
        isVerified: false,
      ),
      joinCode: '',
      currentSong: null,
      currentReel: null,
    ));
  }

  static void dispose() {
    _partyController.close();
    _chatController.close();
  }
}

