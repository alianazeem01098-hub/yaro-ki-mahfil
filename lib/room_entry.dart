import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class RoomEntryPanther extends StatefulWidget {
  const RoomEntryPanther({super.key});

  @override
  State<RoomEntryPanther> createState() => _RoomEntryPantherState();
}

class _RoomEntryPantherState extends State<RoomEntryPanther> {
  late VideoPlayerController _controller;
  bool _show = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/panther_entry.mp4")
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });

    // 4 sec baad panther apne aap hat jayega
    Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _show = false);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    if (!_controller.value.isInitialized) return const SizedBox.shrink();

    return IgnorePointer(
      child: Center(
        child: SizedBox(
          height: 300,
          width: 300,
          // Yahi line transparent karegi - kaala background gayab, sirf panther dikhega
          child: ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black,
              BlendMode.screen,
            ),
            child: VideoPlayer(_controller),
          ),
        ),
      ),
    );
  }
}