import 'package:flutter/material.dart';
import '../../models/reel.dart';
import '../../constants/app_constants.dart';

class EngagementButtons extends StatefulWidget {
  final Reel reel;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onBookmark;

  const EngagementButtons({
    super.key,
    required this.reel,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onBookmark,
  });

  @override
  State<EngagementButtons> createState() => _EngagementButtonsState();
}

class _EngagementButtonsState extends State<EngagementButtons>
    with TickerProviderStateMixin {
  late AnimationController _likeAnimationController;
  late AnimationController _bookmarkAnimationController;
  late Animation<double> _likeScaleAnimation;
  late Animation<double> _bookmarkScaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Like animation controller
    _likeAnimationController = AnimationController(
      duration: AppConstants.shortAnimation,
      vsync: this,
    );
    
    _likeScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _likeAnimationController,
      curve: Curves.elasticOut,
    ));

    // Bookmark animation controller
    _bookmarkAnimationController = AnimationController(
      duration: AppConstants.shortAnimation,
      vsync: this,
    );
    
    _bookmarkScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _bookmarkAnimationController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _likeAnimationController.dispose();
    _bookmarkAnimationController.dispose();
    super.dispose();
  }

  void _handleLike() {
    _likeAnimationController.forward().then((_) {
      _likeAnimationController.reverse();
    });
    widget.onLike();
  }

  void _handleBookmark() {
    _bookmarkAnimationController.forward().then((_) {
      _bookmarkAnimationController.reverse();
    });
    widget.onBookmark();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Like Button
        _buildEngagementButton(
          icon: widget.reel.isLiked ? Icons.favorite : Icons.favorite_border,
          count: widget.reel.likeCount,
          isActive: widget.reel.isLiked,
          onTap: _handleLike,
          animation: _likeScaleAnimation,
          color: widget.reel.isLiked ? Colors.red : Colors.white,
        ),
        
        const SizedBox(height: AppConstants.largePadding),
        
        // Comment Button
        _buildEngagementButton(
          icon: Icons.chat_bubble_outline,
          count: widget.reel.commentCount,
          isActive: false,
          onTap: widget.onComment,
          color: Colors.white,
        ),
        
        const SizedBox(height: AppConstants.largePadding),
        
        // Share Button
        _buildEngagementButton(
          icon: Icons.share,
          count: widget.reel.shareCount,
          isActive: false,
          onTap: widget.onShare,
          color: Colors.white,
        ),
        
        const SizedBox(height: AppConstants.largePadding),
        
        // Bookmark Button
        _buildEngagementButton(
          icon: widget.reel.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
          count: 0, // Bookmarks don't show count
          isActive: widget.reel.isBookmarked,
          onTap: _handleBookmark,
          animation: _bookmarkScaleAnimation,
          color: widget.reel.isBookmarked ? theme.colorScheme.primary : Colors.white,
          showCount: false,
        ),
      ],
    );
  }

  Widget _buildEngagementButton({
    required IconData icon,
    required int count,
    required bool isActive,
    required VoidCallback onTap,
    required Color color,
    Animation<double>? animation,
    bool showCount = true,
  }) {
    Widget button = GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppConstants.minTouchTarget,
        height: AppConstants.minTouchTarget,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(AppConstants.minTouchTarget / 2),
        ),
        child: Icon(
          icon,
          color: color,
          size: 24,
        ),
      ),
    );

    // Apply animation if provided
    if (animation != null) {
      button = AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          return Transform.scale(
            scale: animation.value,
            child: child,
          );
        },
        child: button,
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        button,
        if (showCount && count > 0) ...[
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            _formatCount(count),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    } else {
      return count.toString();
    }
  }
}