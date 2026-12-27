import 'dart:math';
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> with SingleTickerProviderStateMixin {
  String? seatEmoji;
  late AnimationController _dance;

  final List<String> emojis = [
    "😂","🤣","😭","😢","😍","😘","😡","😤","🥳","😎",
    "🤪","😜","😇","😈","🥰","😋","🤩","😴","🤯","😱",
    "👏","🙏","💪","🔥","❤️","💔","🌹","👑","🎉","🎊",
    "💃","🕺","🐒","🐶","🐱","🦁","🐼","👻","💀","🤖",
    "😹","😻","😸","😺","🙈","🙉","🙊","🐥","🦄","🌈",
  ];

  @override
  void initState() {
    super.initState();
    _dance = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
  }
  @override
  void dispose() { _dance.dispose(); super.dispose(); }

  void showEmoji(String e) async {
    setState(() { seatEmoji = e; });
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) setState(() { seatEmoji = null; });
    if (mounted) Navigator.pop(context);
  }

  void openPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SizedBox(
        height: 380,
        child: Column(
          children: [
            const Padding(padding: EdgeInsets.all(12), child: Text("Emoji Chuno - 50 Dancing Emoji 💃", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 10, crossAxisSpacing: 10),
                itemCount: emojis.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => showEmoji(emojis[i]),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                    child: Center(child: Text(emojis[i], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none))),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ZegoUIKitPrebuiltLiveAudioRoom(
          appID: 542867046,
          appSign: "030e8cf7dbc674f8377c943f3c43a20b29aff8a02a4a0aba7d9a6bb3c60654c1",
          userID: "user_${DateTime.now().millisecondsSinceEpoch}",
          userName: "Yaar",
          roomID: widget.roomID,
          config: ZegoUIKitPrebuiltLiveAudioRoomConfig(),
        ),

        // SEAT PE DANCING EMOJI - Bina kaale dabbe ke, seedha seat pe
        if (seatEmoji != null)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.24,
            left: 0, right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _dance,
                builder: (_, child) {
                  double t = _dance.value;
                  return Transform.translate(
                    offset: Offset(sin(t * 6.28) * 8, -sin(t * 3.14) * 12),
                    child: Transform.rotate(angle: sin(t * 6.28) * 0.2, child: child),
                  );
                },
                child: Text(seatEmoji!, style: const TextStyle(fontSize: 95, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black45, blurRadius: 10)])),
              ),
            ),
          ),

        // NEECHE BUTTON
        Positioned(
          left: 12, right: 12, bottom: 18,
          child: GestureDetector(
            onTap: openPanel,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(30)),
              child: const Center(child: Text("😂  Emoji Dabao - 50 Dancing Emoji  💃", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15, decoration: TextDecoration.none))),
            ),
          ),
        ),
      ],
    );
  }
}