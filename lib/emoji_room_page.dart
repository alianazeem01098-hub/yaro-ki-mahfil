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
  AnimatedEmojiData? bigEmoji;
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

  void openGift() {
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

  void openPK() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(padding: EdgeInsets.all(14), child: Text("PK Timer Chuno", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          for (int m in [10, 20, 40, 60])
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  setState(() { pkOn = true; pkSec = m * 60; });
                  pkTimer?.cancel();
                  pkTimer = Timer.periodic(const Duration(seconds: 1), (t) {
                    if (pkSec <= 0) { t.cancel(); if (mounted) setState(() { pkOn = false; }); }
                    else { if (mounted) setState(() { pkSec--; }); }
                  });
                },
                child: Container(padding: const EdgeInsets.symmetric(vertical: 12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)), child: Center(child: Text("$m Minute PK", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
              ),
            ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget btn(String icon, String label, VoidCallback onTap, {bool active = false}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: active ? const Color(0xFFFFD700) : Colors.white, shape: BoxShape.circle), child: Text(icon, style: const TextStyle(fontSize: 20, decoration: TextDecoration.none))),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, decoration: TextDecoration.none)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ZegoUIKitPrebuiltLiveAudioRoom(
            appID: 542687046,
            appSign: "0308ecfdb6c47f37743f3c43a2b29af8f82aaaba9d6abb6c06541a0",
            userID: DateTime.now().millisecondsSinceEpoch.toString(),
            userName: "Yaar",
            roomID: widget.roomID,
            config: ZegoUIKitPrebuiltLiveAudioRoomConfig(),
          ),
          Positioned(
            top: 45, left: 12, right: 12,
            child: Row(
              children: [
                GestureDetector(onTap: openSettings, child: Container(padding: const EdgeInsets.all(3), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: CircleAvatar(radius: 22, backgroundColor: const Color(0xFF2A1650), child: Text(roomDP, style: const TextStyle(fontSize: 24, decoration: TextDecoration.none))))),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)), Text("$followers Followers - $seatCount Seat - ${isLocked ? 'Locked' : 'Unlocked'}", style: const TextStyle(color: Colors.white70, fontSize: 11, decoration: TextDecoration.none))])),
                GestureDetector(onTap: () { setState(() { isFollowed = !isFollowed; followers += isFollowed ? 1 : -1; }); }, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7), decoration: BoxDecoration(color: isFollowed ? Colors.white : const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)), child: Text(isFollowed ? "Following" : "+ Follow", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, decoration: TextDecoration.none)))),
                const SizedBox(width: 6),
                for (var g in topGifters) Container(margin: const EdgeInsets.only(left: 3), child: CircleAvatar(radius: 15, backgroundColor: Colors.orange, child: Text(g, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)))),
              ],
            ),
          ),
          if (pkOn) Positioned(top: 100, left: 12, right: 12, child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)), child: Center(child: Text("PK LIVE - ${(pkSec ~/ 60).toString().padLeft(2, '0')}:${(pkSec % 60).toString().padLeft(2, '0')}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none))))),
          if (bigEmoji != null) Positioned(top: MediaQuery.of(context).size.height * 0.30, left: 0, right: 0, child: Center(child: AnimatedEmoji(bigEmoji!, size: 110))),
          Positioned(
            left: 10, right: 10, bottom: 14,
            child: Container(padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6), decoration: BoxDecoration(color: Colors.black.withOpacity(0.75), borderRadius: BorderRadius.circular(30)), child: Row(children: [btn(micOn ? "🎤" : "🔇", "Mic", () => setState(() { micOn = !micOn; }), active: micOn), btn("😀", "Emoji", openEmoji), btn("🎁", "Gift", openGift), btn("⚔️", "PK", openPK, active: pkOn)])),
          ),
        ],
      ),
    );
  }
}