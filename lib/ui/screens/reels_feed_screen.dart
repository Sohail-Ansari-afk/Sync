import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../models/reel.dart';
import '../../services/reel_service.dart';
import '../../constants/app_constants.dart';
import '../widgets/reel_item.dart';

class ReelsFeedScreen extends StatefulWidget {
  const ReelsFeedScreen({super.key});

  @override
  State<ReelsFeedScreen> createState() => _ReelsFeedScreenState();
}

class _ReelsFeedScreenState extends State<ReelsFeedScreen> {
  late PageController _pageController;
  List<Reel> _reels = [];
  int _currentIndex = 0;
  Map<String, VideoPlayerController> _videoControllers = {};
  bool _isFetchingMore = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _loadReels();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _disposeVideoControllers();
    super.dispose();
  }

  void _loadReels() {
    // Start with network source (YouTube). No local dummy data.
    ReelService.getYoutubeReels().then((ytReels) {
      if (!mounted) return;
      setState(() {
        _reels = ytReels;
        _hasMore = ytReels.isNotEmpty; // if empty, stop showing loader
      });
      _initializeVideoControllers();
    });
  }

  void _initializeVideoControllers() {
    for (final reel in _reels) {
      _videoControllers[reel.id] = VideoPlayerController.networkUrl(
        Uri.parse(reel.videoUrl),
      )..initialize().then((_) {
          if (mounted) {
            setState(() {});
          }
        });
    }
  }

  void _disposeVideoControllers() {
    for (final controller in _videoControllers.values) {
      controller.dispose();
    }
    _videoControllers.clear();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
    _maybeFetchMore(index);
    
    // Pause all videos except current
    for (int i = 0; i < _reels.length; i++) {
      final controller = _videoControllers[_reels[i].id];
      if (controller != null) {
        if (i == index) {
          controller.play();
        } else {
          controller.pause();
        }
      }
    }
  }

  Future<void> _maybeFetchMore(int index) async {
    if (_isFetchingMore) return;
    if (!_hasMore) return;
    if (index >= _reels.length - 3) {
      _isFetchingMore = true;
      try {
        // Prefer related videos if current is a YouTube reel
        List<Reel> more = [];
        if (_reels.isNotEmpty) {
          final seed = _reels[index.clamp(0, _reels.length - 1)];
          if (seed.youtubeVideoId != null) {
            more = await ReelService.getRelatedReels(seedVideoId: seed.youtubeVideoId!);
          }
        }
        if (more.isEmpty) {
          more = await ReelService.getYoutubeReels();
        }
        if (!mounted) return;
        if (more.isEmpty) {
          setState(() { _hasMore = false; });
        } else {
          setState(() { _reels.addAll(more); });
          for (final reel in more) {
            if (reel.youtubeVideoId == null && !_videoControllers.containsKey(reel.id)) {
              _videoControllers[reel.id] = VideoPlayerController.networkUrl(Uri.parse(reel.videoUrl))
                ..initialize().then((_) { if (mounted) setState(() {}); });
            }
          }
        }
      } finally {
        _isFetchingMore = false;
      }
    }
  }

  void _onReelUpdated(Reel updatedReel) {
    setState(() {
      final index = _reels.indexWhere((reel) => reel.id == updatedReel.id);
      if (index != -1) {
        _reels[index] = updatedReel;
      }
    });
  }

  bool _onScrollNotification(ScrollNotification notification) {
    // Infinite scrolling based on official ScrollNotification patterns
    final metrics = notification.metrics;
    // Only act on updates/ends to reduce call frequency
    if (notification is ScrollUpdateNotification || notification is ScrollEndNotification) {
      // When within 200px of the bottom, request more
      if (metrics.pixels >= metrics.maxScrollExtent - 200) {
        _maybeFetchMore(_currentIndex);
      }
    }
    return false; // Allow notification to continue bubbling
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: _reels.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                ),
              )
            : NotificationListener<ScrollNotification>(
                onNotification: _onScrollNotification,
                child: PageView.builder(
                  controller: _pageController,
                  scrollDirection: Axis.vertical,
                  onPageChanged: _onPageChanged,
                  itemCount: _reels.length + (_hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= _reels.length) {
                      // Loader sentinel; trigger fetch
                      _maybeFetchMore(_reels.length - 1);
                      return const Center(child: CircularProgressIndicator());
                    }
                    final reel = _reels[index];
                    final videoController = _videoControllers[reel.id];
                    
                    return ReelItem(
                      reel: reel,
                      videoController: videoController,
                      onReelUpdated: _onReelUpdated,
                    );
                  },
                ),
              ),
      ),
    );
  }
}

