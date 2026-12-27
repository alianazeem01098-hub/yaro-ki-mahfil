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
  }  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => SizedBox(
        height: 300,
        child: Column(
          children: [
            Padding(padding: const EdgeInsets.all(12), child: Text("Coins 🪙 $coins", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10),
                itemCount: giftE.length,
                itemBuilder: (c, i) => GestureDetector(
                  onTap: () { if (coins >= giftP[i]) setState(() { coins -= giftP[i]; }); Navigator.pop(context); },
                  child: Container(decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(giftE[i], style: const TextStyle(fontSize: 30, decoration: TextDecoration.none)), Text("${giftP[i]} 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold, decoration: TextDecoration.none))])),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(
        builder: (c, setM) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Room Settings", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 12),
              Row(children: [for (var d in ["🎤", "🔥", "👑", "🌹", "⭐"]) GestureDetector(onTap: () { setState(() { roomDP = d; }); setM(() {}); }, child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: roomDP == d ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle), child: Text(d, style: const TextStyle(fontSize: 22, decoration: TextDecoration.none))))]),
              const SizedBox(height: 12),
              Row(children: [for (int s in [1, 2, 6, 8, 12]) GestureDetector(onTap: () { setState(() { seatCount = s; }); setM(() {}); }, child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: seatCount == s ? const Color(0xFFFFD700) : Colors.white10, borderRadius: BorderRadius.circular(20)), child: Text("$s Seat", style: TextStyle(color: seatCount == s ? Colors.black : Colors.white, fontWeight: FontWeight.bold))))]),
              const SizedBox(height: 12),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Room Locked", style: TextStyle(color: Colors.white)), Switch(value: isLocked, activeColor: const Color(0xFFFFD700), onChanged: (v) { setState(() { isLocked = v; }); setM(() {}); })]),
            ],
          ),
        ),
      ),
    );
  }

  void open