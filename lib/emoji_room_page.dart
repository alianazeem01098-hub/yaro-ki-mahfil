import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> with SingleTickerProviderStateMixin {
  String? bigEmoji;
  late AnimationController _c;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scale = CurvedAnimation(parent: _c, curve: Curves.elasticOut);
  }

  @override
  void dispose() { _c.dispose(); super.dispose(); }

  void sendEmoji(String emoji) async {
    setState(() { bigEmoji = emoji; });
    _c.reset(); _c.forward();
    await Future.delayed(const Duration(seconds: 2200));
    if (mounted) setState(() { bigEmoji = null; });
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

        // SEAT KE UPAR BADA EMOJI - Yahi teri wali seat hai, 3rd row middle
        if (bigEmoji != null)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.22,
            left: 0, right: 0,
            child: Center(
              child: ScaleTransition(
                scale: _scale,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20)],
                  ),
                  child: Text(
                    bigEmoji!,
                    style: const TextStyle(fontSize: 90, decoration: TextDecoration.none),
                  ),
                ),
              ),
            ),
          ),

        // NEECHE BUTTON PATTI
        Positioned(
          left: 12, right: 12, bottom: 18,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.7), borderRadius: BorderRadius.circular(30)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var e in ["😂","😘","😡","👏","🔥","😮"])
                  GestureDetector(
                    onTap: () => sendEmoji(e),
                    child: Text(e, style: const TextStyle(fontSize: 32, decoration: TextDecoration.none)),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}