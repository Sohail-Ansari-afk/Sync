import 'package:flutter/material.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';
import '../../models/party.dart';
import '../../services/party_service.dart';
import '../../constants/app_constants.dart';
import '../widgets/party_member_list.dart';
import '../widgets/party_chat_panel.dart';
import '../widgets/party_audio_controls.dart';

class PartyLobbyScreen extends StatefulWidget {
  final Party? party;

  const PartyLobbyScreen({
    super.key,
    this.party,
  });

  @override
  State<PartyLobbyScreen> createState() => _PartyLobbyScreenState();
}

class _PartyLobbyScreenState extends State<PartyLobbyScreen> {
  Party? _currentParty;
  bool _isHost = false;
  double _systemVolume = 0.8;

  @override
  void initState() {
    super.initState();
    _currentParty = widget.party;
    _isHost = _currentParty?.hostId == 'current_user';
    _initializeVolume();
    _listenToPartyUpdates();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _initializeVolume() async {
    try {
      final volume = await FlutterVolumeController.getVolume();
      if (volume != null) {
        setState(() => _systemVolume = volume);
      }
    } catch (e) {
      // Handle volume control error
    }
  }

  void _listenToPartyUpdates() {
    PartyService.partyStream.listen((party) {
      if (mounted) {
        setState(() {
          _currentParty = party;
          _isHost = party.hostId == 'current_user';
        });
      }
    });
  }

  void _leaveParty() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave Party'),
        content: const Text('Are you sure you want to leave this party?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              PartyService.leaveParty();
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
  }

  void _shareParty() {
    if (_currentParty != null) {
      // Share functionality will be implemented in the widget
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    
    if (_currentParty == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Party'),
        ),
        body: const Center(
          child: Text('No party found'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(_currentParty!.name),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _shareParty,
            icon: const Icon(Icons.share),
          ),
          IconButton(
            onPressed: _leaveParty,
            icon: const Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: Column(
        children: [
          // Party Info Header
          _buildPartyHeader(theme),
          
          // Main Content
          Expanded(
            child: Row(
              children: [
                // Left Side - Member List
                Expanded(
                  flex: 2,
                  child: PartyMemberList(
                    members: _currentParty!.members,
                    isHost: _isHost,
                  ),
                ),
                
                // Divider
                Container(
                  width: 1,
                  color: theme.colorScheme.outline.withOpacity(0.2),
                ),
                
                // Right Side - Chat Panel
                Expanded(
                  flex: 1,
                  child: PartyChatPanel(
                    partyId: _currentParty!.id,
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Audio Controls
          if (_isHost) _buildHostControls(theme),
        ],
      ),
    );
  }

  Widget _buildPartyHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          // Party Code
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.defaultPadding,
              vertical: AppConstants.smallPadding,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.group,
                  color: theme.colorScheme.primary,
                  size: 16,
                ),
                const SizedBox(width: AppConstants.smallPadding),
                Text(
                  _currentParty!.code,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: AppConstants.defaultPadding),
          
          // Member Count
          Text(
            '${_currentParty!.members.length} members',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          
          const Spacer(),
          
          // Status Indicator
          _buildStatusIndicator(theme),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator(ThemeData theme) {
    Color statusColor;
    IconData statusIcon;
    String statusText;

    switch (_currentParty!.status) {
      case PartyStatus.waiting:
        statusColor = Colors.orange;
        statusIcon = Icons.schedule;
        statusText = 'Waiting';
        break;
      case PartyStatus.playing:
        statusColor = Colors.green;
        statusIcon = Icons.play_circle;
        statusText = 'Playing';
        break;
      case PartyStatus.paused:
        statusColor = Colors.blue;
        statusIcon = Icons.pause_circle;
        statusText = 'Paused';
        break;
      case PartyStatus.ended:
        statusColor = Colors.grey;
        statusIcon = Icons.stop_circle;
        statusText = 'Ended';
        break;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          statusIcon,
          color: statusColor,
          size: 16,
        ),
        const SizedBox(width: AppConstants.smallPadding),
        Text(
          statusText,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: statusColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildHostControls(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: PartyAudioControls(
        party: _currentParty!,
        onPlaybackUpdate: (trackId, position, isPlaying, volume) {
          PartyService.updatePlaybackStatus(
            trackId: trackId,
            position: position,
            isPlaying: isPlaying,
            volume: volume,
          );
        },
      ),
    );
  }
}
