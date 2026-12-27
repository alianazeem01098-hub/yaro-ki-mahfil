import 'dart:math';
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> {
  List<Widget> flying = [];

  void sendEmoji(String emoji) {
    final id = DateTime.now().millisecondsSinceEpoch;
    final left = Random().nextDouble() * 250 + 30;
    setState(() {
      flying.add(Positioned(
        key: ValueKey(id),
        left: left,
        bottom: 120,
        child: TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(seconds: 2),
          builder: (context, double v, child) {
            return Opacity(
              opacity: 1 - v,
              child: Transform.translate(
                offset: Offset(0, -v * 350),
                child: Text(emoji, style: const TextStyle(fontSize: 45)),
              ),
            );
          },
          onEnd: () {
            if(mounted) setState(() { flying.removeWhere((w) => (w.key as ValueKey).value == id); });
          },
        ),
      ));
    });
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
        ...flying,
        Positioned(
          left: 12, right: 12, bottom: 18,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(30)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var e in ["😂","❤️","😡","👏","🔥","😮"])
                  GestureDetector(
                    onTap: () => sendEmoji(e),
                    child: Text(e, style: const TextStyle(fontSize: 30)),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}