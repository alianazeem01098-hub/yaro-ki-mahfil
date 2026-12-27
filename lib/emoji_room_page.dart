import 'dart:async';
import 'package:flutter/material.dart';
import 'package:animated_emoji/animated_emoji.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';
import 'emoji_box.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> {
  AnimatedEmojis? bigEmoji;
  String roomDP = "🎤";
  bool isFollowed = false;
  int followers = 128;
  int seatCount = 8;
  bool isLocked = false;
  int coins = 100;
  bool micOn = true;
  bool pkOn = false;
  int pkSec = 0;
  Timer? pkTimer;
  List<String> topGifters = ["A", "R", "S"];
  List<String> giftE = ["🌹", "💎", "👑", "🚗", "🏰", "🎁"];
  List<int> giftP = [5, 10, 20, 50, 100, 500];

  @override
  void dispose() {
    pkTimer?.cancel();
    super.dispose();
  }

  void openEmoji() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => EmojiBox(
        onPick: (e) {
          Navigator.pop(context);
          setState(() { bigEmoji = e; });
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) setState(() { bigEmoji = null; });
          });
        },
      ),
    );
  }