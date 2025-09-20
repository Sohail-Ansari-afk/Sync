import 'package:flutter/material.dart';
import '../../models/party.dart';
import '../../constants/app_constants.dart';

class PartyAudioControls extends StatefulWidget {
  final Party party;
  final Function(String? trackId, double? position, bool? isPlaying, double? volume) onPlaybackUpdate;

  const PartyAudioControls({
    super.key,
    required this.party,
    required this.onPlaybackUpdate,
  });

  @override
  State<PartyAudioControls> createState() => _PartyAudioControlsState();
}

class _PartyAudioControlsState extends State<PartyAudioControls> {
  bool _isPlaying = false;
  double _currentPosition = 0.0;
  double _masterVolume = 0.8;
  String? _currentTrackId;

  @override
  void initState() {
    super.initState();
    _isPlaying = widget.party.isPlaying;
    _currentPosition = widget.party.currentPosition;
    _masterVolume = widget.party.masterVolume;
    _currentTrackId = widget.party.currentTrackId;
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
    widget.onPlaybackUpdate(_currentTrackId, _currentPosition, _isPlaying, _masterVolume);
  }

  void _seekTo(double position) {
    setState(() {
      _currentPosition = position;
    });
    widget.onPlaybackUpdate(_currentTrackId, _currentPosition, _isPlaying, _masterVolume);
  }

  void _updateVolume(double volume) {
    setState(() {
      _masterVolume = volume;
    });
    widget.onPlaybackUpdate(_currentTrackId, _currentPosition, _isPlaying, _masterVolume);
  }

  void _selectTrack() {
    // TODO: Implement track selection
    setState(() {
      _currentTrackId = 'track_${DateTime.now().millisecondsSinceEpoch}';
    });
    widget.onPlaybackUpdate(_currentTrackId, 0.0, _isPlaying, _masterVolume);
  }

  String _formatDuration(double seconds) {
    final minutes = (seconds / 60).floor();
    final remainingSeconds = (seconds % 60).floor();
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Track Info
        _buildTrackInfo(theme),
        
        const SizedBox(height: AppConstants.defaultPadding),
        
        // Progress Bar
        _buildProgressBar(theme),
        
        const SizedBox(height: AppConstants.defaultPadding),
        
        // Main Controls
        _buildMainControls(theme),
        
        const SizedBox(height: AppConstants.defaultPadding),
        
        // Volume Control
        _buildVolumeControl(theme),
        
        const SizedBox(height: AppConstants.defaultPadding),
        
        // Sync Status
        _buildSyncStatus(theme),
      ],
    );
  }

  Widget _buildTrackInfo(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Row(
        children: [
          // Album Art
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: NetworkImage('https://picsum.photos/200/200?random=1'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          const SizedBox(width: AppConstants.defaultPadding),
          
          // Track Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _currentTrackId != null ? 'Epic Drop' : 'No track selected',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _currentTrackId != null ? 'DJ Producer' : 'Select a track to start',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          
          // Select Track Button
          IconButton(
            onPressed: _selectTrack,
            icon: Icon(
              Icons.library_music,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar(ThemeData theme) {
    return Column(
      children: [
        Slider(
          value: _currentPosition.clamp(0.0, 180.0), // Assuming 3-minute track
          min: 0.0,
          max: 180.0,
          onChanged: _seekTo,
          activeColor: theme.colorScheme.primary,
          inactiveColor: theme.colorScheme.primary.withOpacity(0.3),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _formatDuration(_currentPosition),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            Text(
              _formatDuration(180.0),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMainControls(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Previous Track
        IconButton(
          onPressed: () {
            // TODO: Implement previous track
          },
          icon: const Icon(Icons.skip_previous),
          iconSize: 32,
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
        
        // Play/Pause
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: _togglePlayPause,
            icon: Icon(
              _isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
              size: 32,
            ),
          ),
        ),
        
        // Next Track
        IconButton(
          onPressed: () {
            // TODO: Implement next track
          },
          icon: const Icon(Icons.skip_next),
          iconSize: 32,
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
      ],
    );
  }

  Widget _buildVolumeControl(ThemeData theme) {
    return Row(
      children: [
        Icon(
          Icons.volume_down,
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
        Expanded(
          child: Slider(
            value: _masterVolume,
            min: 0.0,
            max: 1.0,
            divisions: 20,
            onChanged: _updateVolume,
            activeColor: theme.colorScheme.primary,
            inactiveColor: theme.colorScheme.primary.withOpacity(0.3),
          ),
        ),
        Icon(
          Icons.volume_up,
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
        const SizedBox(width: AppConstants.smallPadding),
        Text(
          '${(_masterVolume * 100).round()}%',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSyncStatus(ThemeData theme) {
    final syncedMembers = widget.party.members.where((m) => m.syncStatus == SyncStatus.synced).length;
    final totalMembers = widget.party.members.length;
    final isAllSynced = syncedMembers == totalMembers;
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: AppConstants.smallPadding,
      ),
      decoration: BoxDecoration(
        color: isAllSynced 
          ? Colors.green.withOpacity(0.1)
          : Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isAllSynced ? Icons.check_circle : Icons.sync,
            color: isAllSynced ? Colors.green : Colors.orange,
            size: 16,
          ),
          const SizedBox(width: AppConstants.smallPadding),
          Text(
            isAllSynced 
              ? 'All synced ($syncedMembers/$totalMembers)'
              : 'Syncing... ($syncedMembers/$totalMembers)',
            style: theme.textTheme.bodySmall?.copyWith(
              color: isAllSynced ? Colors.green : Colors.orange,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

