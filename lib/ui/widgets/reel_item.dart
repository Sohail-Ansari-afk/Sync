import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'package:share_plus/share_plus.dart';
import '../../models/reel.dart';
import '../../services/reel_service.dart';
import '../../constants/app_constants.dart';
import 'engagement_buttons.dart';
import 'comment_modal.dart';
import 'party_creation_dialog.dart';

class ReelItem extends StatefulWidget {
  final Reel reel;
  final VideoPlayerController? videoController;
  final Function(Reel) onReelUpdated;

  const ReelItem({
    super.key,
    required this.reel,
    required this.videoController,
    required this.onReelUpdated,
  });

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  bool _isPlaying = false;
  bool _showControls = false;
  YoutubePlayerController? _ytController;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() {
    if (widget.reel.youtubeVideoId != null) {
      _ytController = YoutubePlayerController(
        params: const YoutubePlayerParams(
          showControls: false,
          mute: false,
          showFullscreenButton: false,
          enableCaption: false,
          playsInline: true,
          loop: true,
        ),
      );
      _ytController!.loadVideoById(videoId: widget.reel.youtubeVideoId!);
      _isPlaying = true;
    } else if (widget.videoController != null) {
      widget.videoController!.addListener(_videoListener);
      if (widget.videoController!.value.isInitialized) {
        setState(() {
          _isPlaying = widget.videoController!.value.isPlaying;
        });
      }
    }
  }

  void _videoListener() {
    if (mounted) {
      setState(() {
        _isPlaying = widget.videoController?.value.isPlaying ?? false;
      });
    }
  }

  @override
  void dispose() {
    widget.videoController?.removeListener(_videoListener);
    super.dispose();
  }

  void _togglePlayPause() {
    if (_ytController != null) {
      if (_isPlaying) {
        _ytController!.pauseVideo();
      } else {
        _ytController!.playVideo();
      }
      setState(() => _isPlaying = !_isPlaying);
    } else if (widget.videoController != null) {
      if (_isPlaying) {
        widget.videoController!.pause();
      } else {
        widget.videoController!.play();
      }
    }
  }

  void _onLike() {
    try {
      final updatedReel = ReelService.toggleLike(widget.reel.id);
      widget.onReelUpdated(updatedReel);
    } catch (e) {
      _showErrorSnackBar('Failed to update like');
    }
  }

  void _onBookmark() {
    try {
      final updatedReel = ReelService.toggleBookmark(widget.reel.id);
      widget.onReelUpdated(updatedReel);
    } catch (e) {
      _showErrorSnackBar('Failed to update bookmark');
    }
  }

  void _onShare() {
    try {
      ReelService.incrementShare(widget.reel.id);
      Share.share(
        'Check out this amazing music reel: ${widget.reel.title} by ${widget.reel.artist}',
        subject: 'Music Reel: ${widget.reel.title}',
      );
    } catch (e) {
      _showErrorSnackBar('Failed to share');
    }
  }

  void _onComment() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CommentModal(reel: widget.reel),
    );
  }

  void _onStartParty() {
    showDialog(
      context: context,
      builder: (context) => PartyCreationDialog(
        reelId: widget.reel.id,
        trackTitle: widget.reel.songTitle,
        artistName: widget.reel.artist,
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    
    return Container(
      width: size.width,
      height: size.height,
      color: Colors.black,
      child: Stack(
        children: [
            // Video Player
            _buildVideoPlayer(),
            
            // Tap layer handled per player builder to avoid blocking scroll
            
            // Video Controls Overlay
            if (_showControls) _buildVideoControls(),
            
            // Bottom Gradient Overlay
            _buildBottomGradient(),
            
            // Content Overlay
            _buildContentOverlay(),
            
            // Engagement Buttons (Right Side)
            _buildEngagementButtons(),
            
            // Top Info Bar
            _buildTopInfoBar(),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    if (_ytController != null) {
      final double bottomClearance = kBottomNavigationBarHeight + AppConstants.minTouchTarget + AppConstants.defaultPadding;
      return Positioned(
        left: 0,
        right: 0,
        top: 0,
        bottom: bottomClearance,
        child: Stack(
          fit: StackFit.expand,
          children: [
            IgnorePointer(
              ignoring: true,
              child: FittedBox(
                alignment: Alignment.center,
                fit: BoxFit.cover,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.width / (16 / 9),
                  child: YoutubePlayer(controller: _ytController!),
                ),
              ),
            ),
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _togglePlayPause,
              ),
            ),
          ],
        ),
      );
    }
    if (widget.videoController == null || !widget.videoController!.value.isInitialized) {
      return Container(
        color: Colors.grey[900],
        child: Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      );
    }

    final double bottomClearance = kBottomNavigationBarHeight + AppConstants.minTouchTarget + AppConstants.defaultPadding;
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      bottom: bottomClearance,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            ignoring: true,
            child: FittedBox(
              alignment: Alignment.center,
              fit: BoxFit.cover,
              child: SizedBox(
                width: widget.videoController!.value.size.width,
                height: widget.videoController!.value.size.height,
                child: VideoPlayer(widget.videoController!),
              ),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _togglePlayPause,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoControls() {
    return Container(
      color: Colors.black.withOpacity(0.3),
      child: Center(
        child: Icon(
          _isPlaying ? Icons.pause : Icons.play_arrow,
          color: Colors.white,
          size: 80,
        ),
      ),
    );
  }

  Widget _buildBottomGradient() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withOpacity(0.7),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContentOverlay() {
    final theme = Theme.of(context);
    
    return Positioned(
      bottom: kBottomNavigationBarHeight,
      left: AppConstants.defaultPadding,
      right: 80, // Leave space for engagement buttons
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Creator Info
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(widget.reel.creatorAvatarUrl),
              ),
              const SizedBox(width: AppConstants.smallPadding),
              Text(
                widget.reel.creatorName,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          // Description
          Text(
            widget.reel.description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              height: 1.3,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          // Music Info
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  image: DecorationImage(
                    image: NetworkImage(widget.reel.albumArtUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.smallPadding),
              Expanded(
                child: Text(
                  '${widget.reel.songTitle} - ${widget.reel.artist}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              // Start Party Button
              GestureDetector(
                onTap: _onStartParty,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.smallPadding,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.party_mode,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Start Party',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEngagementButtons() {
    return Positioned(
      right: AppConstants.defaultPadding,
      bottom: kBottomNavigationBarHeight,
      child: EngagementButtons(
        reel: widget.reel,
        onLike: _onLike,
        onComment: _onComment,
        onShare: _onShare,
        onBookmark: _onBookmark,
      ),
    );
  }

  Widget _buildTopInfoBar() {
    final theme = Theme.of(context);
    
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.smallPadding,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.5),
              Colors.transparent,
            ],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Following',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: AppConstants.defaultPadding),
                Icon(
                  Icons.more_vert,
                  color: Colors.white,
                  size: 24,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}