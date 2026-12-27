import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> with SingleTickerProviderStateMixin {
  String? seatEmoji;
  String? flyingGift;
  String? bigGift;
  int coins = 100;
String roomDP = "🎤";
bool isFollowed = false;
int followers = 128;
int seatCount = 8;
bool isLocked = false;
String lockPass = "";
bool isVideo = false;
List<String> topGifters = ["A", "R", "S"];
List<String> members = ["Ayesha", "Bilal", "Noor"];
List<String> blocked = ["Bad User 1"];
List<String> admins = ["Yaar"];
  bool micOn = true;
  bool pkOn = false;
  int pkSeconds = 0;
  Timer? pkTimer;
  List<Map<String, String>> chats = [
    {"dp": "Y", "msg": "Hello Yaaro! Mahfil shuru 🔥"},
  ];
  TextEditingController chatCtrl = TextEditingController();
  late AnimationController dance;

  List<String> emojis = ["😂","🤣","😭","😢","😍","😘","😡","😤","🥳","😎","🤪","😜","😇","😈","🥰","😋","🤩","😴","🤯","😱","👏","🙏","💪","🔥","❤️","💔","🌹","👑","🎉","🎊","💃","🕺","🐒","🐶","🐱","🦁","🐼","👻","💀","🤖","😹","😻","😸","😺","🙈","🙉","🙊","🐥","🦄","🌈"];
  List<String> giftE = ["❤️","🌹","☕","🍫","🧸","🎤","💍","👑","🏎️","✈️","🚀","🏰","🦁","🐼","🦄","💎","🍕","🍔","🍩","🎂","🌸","🎁","🎸","🎮","🏆","⭐","✨","🦋","🐳","🍓"];
  List<int> giftP = [1,5,10,20,50,100,150,200,500,1000];

  @override
  void initState() {
    super.initState();
    dance = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
    _load();
  }

  @override
  void dispose() {
    dance.dispose();
    pkTimer?.cancel();
    chatCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    coins = int.tryParse(p.getString("my_coins") ?? "100") ?? 100;
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("my_coins", coins.toString());
  }

  void showEmoji(String e) async {
    setState(() { seatEmoji = e; });
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) setState(() { seatEmoji = null; });
    if (mounted) Navigator.pop(context);
  }

  void openChat() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: chatCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Kuch likho...",
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.white10,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  if (chatCtrl.text.trim().isEmpty) return;
                  setState(() {
                    chats.add({"dp": "Y", "msg": chatCtrl.text.trim()});
                    chatCtrl.clear();
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                  child: const Icon(Icons.send, color: Colors.black),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void openPK() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) {
        return SizedBox(
          height: 300,
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(14),
                child: Text("PK Timer Chuno", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
              ),
              for (int m in [10, 20, 40, 60])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  child: GestureDetector(
                    onTap: () {
                      pkTimer?.cancel();
                      setState(() {
                        pkOn = true;
                        pkSeconds = m * 60;
                      });
                      Navigator.pop(context);
                      pkTimer = Timer.periodic(const Duration(seconds: 1), (t) {
                        if (pkSeconds <= 0) {
                          t.cancel();
                          if (mounted) setState(() { pkOn = false; });
                        } else {
                          if (mounted) setState(() { pkSeconds--; });
                        }
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                      child: Center(child: Text("$m Minute PK", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void openEmoji() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) {
        return SizedBox(
          height: 380,
          child: Column(
            children: [
              const Padding(padding: EdgeInsets.all(12), child: Text("50 Emoji", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 10, crossAxisSpacing: 10),
                  itemCount: emojis.length,
                  itemBuilder: (c, i) {
                    return GestureDetector(
                      onTap: () => showEmoji(emojis[i]),
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                        child: Center(child: Text(emojis[i], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none))),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) {
        return SizedBox(
          height: 450,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Gift", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text("$coins 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.85),
                  itemCount: giftE.length,
                  itemBuilder: (c, i) {
                    int price = giftP[i % 10];
                    return GestureDetector(
                      onTap: () async {
                        if (coins < price) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coin khatam!")));
                          return;
                        }
                        setState(() { coins -= price; });
                        await _save();
                        Navigator.pop(context);
                        if (price >= 500) {
                          setState(() { bigGift = giftE[i]; });
                          await Future.delayed(const Duration(seconds: 3));
                          if (mounted) setState(() { bigGift = null; });
                        } else {
                          setState(() { flyingGift = giftE[i]; });
                          await Future.delayed(const Duration(seconds: 2));
                          if (mounted) setState(() { flyingGift = null; });
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(giftE[i], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none)),
                            Text("$price 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }void openRoomSettings() {
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color(0xFF1A0B30),
    isScrollControlled: true,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setM) {
          return SizedBox(
            height: 560,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text("Room Settings", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 12),
                const Text("Room DP Chuno", style: TextStyle(color: Colors.white)),
                const SizedBox(height: 8),
                Row(children: [
                  for (var d in ["🎤","🔥","👑","🌹","🎸","🎧","💎","🦁"])
                    GestureDetector(onTap: () { setState(() => roomDP = d); setM(() {}); }, child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: roomDP == d ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle), child: Text(d, style: const TextStyle(fontSize: 22, decoration: TextDecoration.none)))),
                ]),
                const SizedBox(height: 14),
                const Text("Seat Kitni Ho? 1 / 2 / 6 / 8", style: TextStyle(color: Colors.white)),
                const SizedBox(height: 8),
                Row(children: [
                  for (var s in [1,2,6,8])
                    GestureDetector(onTap: () { setState(() => seatCount = s); setM(() {}); }, child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), decoration: BoxDecoration(color: seatCount == s ? const Color(0xFFFFD700) : Colors.white10, borderRadius: BorderRadius.circular(20)), child: Text("$s Seat", style: TextStyle(color: seatCount == s ? Colors.black : Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)))),
                ]),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Room Lock", style: TextStyle(color: Colors.white)), Switch(value: isLocked, activeColor: const Color(0xFFFFD700), onChanged: (v) { setState(() => isLocked = v); setM(() {}); })]),
                if (isLocked) TextField(onChanged: (v) => lockPass = v, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: "Password likho - jaise 1234", hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Video Room", style: TextStyle(color: Colors.white)), Switch(value: isVideo, activeColor: const Color(0xFFFFD700), onChanged: (v) { setState(() => isVideo = v); setM(() {}); })]),
                const SizedBox(height: 8),
                Text("Members (${members.length}) : ${members.join(", ")}", style: const TextStyle(color: Colors.white)),
                const SizedBox(height: 8),
                Text("Admin : ${admins.join(", ")}", style: const TextStyle(color: Colors.white)),
                const SizedBox(height: 8),
                Text("Block List : ${blocked.join(", ")}", style: const TextStyle(color: Colors.white)),
              ],
            ),
          );
        },
      );
    },
  );
}void openGifter(String dp) {
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color(0xFF1A0B30),
    builder: (ctx) => SizedBox(
      height: 280,
      child: Column(
        children: [
          const SizedBox(height: 16),
          CircleAvatar(radius: 35, backgroundColor: const Color(0xFFFFD700), child: Text(dp, style: const TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold, decoration: TextDecoration.none))),
          const SizedBox(height: 10),
          Text("User $dp - Profile", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          const Text("Total Gifting: 1250 🪙", style: TextStyle(color: Color(0xFFFFD700))),
          const SizedBox(height: 8),
          const Text("Gift List: 🌹 x5  •  👑 x1  •  ❤️ x10", style: TextStyle(color: Colors.white)),
        ],
      ),
    ),
  );
}

  Widget btn(String icon, String label, VoidCallback onTap, {bool active = false}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: active ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle),
              child: Text(icon, style: const TextStyle(fontSize: 20, decoration: TextDecoration.none)),
            ),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, decoration: TextDecoration.none)),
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
        if (pkOn)Positioned(
  top: 105, left: 12, right: 12,
  child: Row(
    children: [
      GestureDetector(
        onTap: openRoomSettings,
        child: Container(
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
          child: CircleAvatar(radius: 22, backgroundColor: const Color(0xFF2A1650), child: Text(roomDP, style: const TextStyle(fontSize: 24, decoration: TextDecoration.none))),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
            Text("$followers Followers • $seatCount Seat • ${isLocked ? "Locked" : "Unlocked"}", style: const TextStyle(color: Colors.white70, fontSize: 11, decoration: TextDecoration.none)),
          ],
        ),
      ),
      GestureDetector(
        onTap: () => setState(() { isFollowed = !isFollowed; followers += isFollowed ? 1 : -1; }),
        child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7), decoration: BoxDecoration(color: isFollowed ? Colors.white : const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)), child: Text(isFollowed ? "Following" : "+ Follow", style: const TextStyle(color: Colors.black, fontWeight:
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
                child: Text("PK LIVE • ${(pkSeconds ~/ 60).toString().padLeft(2, '0')}:${(pkSeconds % 60).toString().padLeft(2, '0')}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
              ),
            ),
          ),
        Positioned(
          left: 12,
          right: 12,
          top: MediaQuery.of(context).size.height * 0.52,
          child: SizedBox(
            height: 130,
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (c, i) {
                var ch = chats[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      CircleAvatar(radius: 16, backgroundColor: const Color(0xFFFFD700), child: Text(ch["dp"]!, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, decoration: TextDecoration.none))),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(15)),
                          child: Text(ch["msg"]!, style: const TextStyle(color: Colors.white, fontSize: 13, decoration: TextDecoration.none)),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        if (seatEmoji != null)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.24,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: dance,
                builder: (c, child) {
                  double t = dance.value;
                  return Transform.translate(
                    offset: Offset(sin(t * 6.28) * 8, -sin(t * 3.14) * 12),
                    child: Transform.rotate(angle: sin(t * 6.28) * 0.2, child: child),
                  );
                },
                child: Text(seatEmoji!, style: const TextStyle(fontSize: 95, decoration: TextDecoration.none)),
              ),
            ),
          ),
        if (flyingGift != null)
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: Center(
              child: TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(seconds: 2),
                builder: (c, double v, ch) => Transform.translate(offset: Offset(0, -v * 250), child: Text(flyingGift!, style: const TextStyle(fontSize: 60, decoration: TextDecoration.none))),
              ),
            ),
          ),
        if (bigGift != null)
          Positioned.fill(
            child: Container(
              color: Colors.black54,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(bigGift!, style: const TextStyle(fontSize: 150, decoration: TextDecoration.none)),
                    const Text("MEGA GIFT!", style: TextStyle(color: Color(0xFFFFD700), fontSize: 28, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
                  ],
                ),
              ),
            ),
          ),
        Positioned(
          left: 10,
          right: 10,
          bottom: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.75), borderRadius: BorderRadius.circular(30)),
            child: Row(
              children: [
                btn("💬", "Chat", openChat),
                btn(micOn ? "🎤" : "🔇", "Mic", () => setState(() => micOn = !micOn), active: !micOn),
                btn("😂", "Emoji", openEmoji),
                btn("🎁", "Gift", openGift),
                btn("⚔️", "PK", openPK, active: pkOn),
              ],
            ),
          ),
        ),
      ],
    );
  }
}