import 'emoji_box.dart';import 'dart:async';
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
  String roomDP = "🎤";
  bool isFollowed = false;
  int followers = 128;
  int seatCount = 8;
  bool isLocked = false;
  List<String> topGifters = ["A", "R", "S"];
  int coins = 100;
  String roomName = "Yaro Ki Mahfil";
  List<String> members = ["Ayesha", "Bilal", "Noor"];
  List<String> admins = ["Yaar"];
  List<String> blocked = ["Bad User 1"];
  bool micOn = true;
  bool pkOn = false;
  int pkSeconds = 0;
  Timer? pkTimer;
  TextEditingController chatCtrl = TextEditingController();
  List<Map<String, String>> chats = [
    {"dp": "Y", "msg": "Hello Yaaro! Mahfil shuru"},
  ];
  late AnimationController dance;
  List<String> emojis = ["😀","😂","❤️","🔥","🎉","😍","🥳","👏","😎","🤩","💃","🕺","🎤","🎵","⭐","💎","👑","🌹","🍕","🍔"];
  List<String> giftE = ["🌹","💎","👑","🚗","🏰","🎁","❤️","🔥"];
  List<int> giftP = [5, 10, 20, 50, 100, 150, 200, 500, 1000];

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
    p.setString("my_coins", coins.toString());
  }

  void showEmoji(String e) async {
    setState(() { seatEmoji = e; });
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) setState(() { seatEmoji = null; });
  }

  void openChat() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) => Padding(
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
                setState(() { chats.add({"dp": "Y", "msg": chatCtrl.text.trim()}); chatCtrl.clear(); });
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
      ),
    );
  }

  void openPK() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) => SizedBox(
        height: 300,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(14),
              child: Text("PK Timer Chuno", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            ),
            for (int m in [10, 20, 40, 60])
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    setState(() { pkOn = true; pkSeconds = m * 60; });
                    pkTimer?.cancel();
                    pkTimer = Timer.periodic(const Duration(seconds: 1), (t) {
                      if (pkSeconds <= 0) { t.cancel(); if (mounted) setState(() { pkOn = false; }); }
                      else { if (mounted) setState(() { pkSeconds--; }); }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                    child: Center(child: Text("$m Minute PK", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void openEmoji() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) => SizedBox(
        height: 380,
        child: Column(
          children: [
            const Padding(padding: EdgeInsets.all(12), child: Text("50 Emoji", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 10, crossAxisSpacing: 10),
                itemCount: emojis.length,
                itemBuilder: (c, i) => GestureDetector(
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

  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (ctx) => SizedBox(
        height: 450,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Gift", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text("Coins 🪙 $coins", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.85),
                itemCount: giftE.length,
                itemBuilder: (c, i) {
                  int price = giftP[i % giftP.length];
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
                        if (mounted) setState(() { flyingGift = giftE[i]; });
                        await Future.delayed(const Duration(seconds: 3));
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
      ),
    );
  }  void openRoomSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setM) => SizedBox(
          height: 560,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text("Room Settings", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 8),
              const Text("Room DP Chuno", style: TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (var d in ["🎤","🔥","👑","🌹","⭐"])
                    GestureDetector(
                      onTap: () { setState(() { roomDP = d; }); setM(() {}); },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: roomDP == d ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle),
                        child: Text(d, style: const TextStyle(fontSize: 22, decoration: TextDecoration.none)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              const Text("Seat Kitni Ho?", style: TextStyle(color: Colors.white)),
              Row(
                children: [
                  for (int s in [1, 2, 6, 8, 12])
                    GestureDetector(
                      onTap: () { setState(() { seatCount = s; }); setM(() {}); },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: seatCount == s ? const Color(0xFFFFD700) : Colors.white10, borderRadius: BorderRadius.circular(20)),
                        child: Text("$s Seat", style: TextStyle(color: seatCount == s ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Room Locked", style: TextStyle(color: Colors.white)),
                  Switch(value: isLocked, activeColor: const Color(0xFFFFD700), onChanged: (v) { setState(() { isLocked = v; }); setM(() {}); }),
                ],
              ),
              TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(hintText: "Password likho - jaise 1234", hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Video Room", style: TextStyle(color: Colors.white)),
                  Switch(value: false, activeColor: const Color(0xFFFFD700), onChanged: (v) {}),
                ],
              ),
              const SizedBox(height: 8),
              Text("Members : ${members.length}  |  Block List : ${blocked.length}", style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              Text("Admin : ${admins.join(", ")}", style: const TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }

  void openGifter(String dp) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A0B30),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            CircleAvatar(radius: 35, backgroundColor: const Color(0xFFFFD700), child: Text(dp, style: const TextStyle(fontSize: 30, color: Colors.black))),
            const SizedBox(height: 18),
            const Text("User DP - Profile", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            const Text("Total Gifting: 1250 🪙", style: TextStyle(color: Color(0xFFFFD700))),
            const SizedBox(height: 8),
            const Text("Gift List: 🌹 x10", style: TextStyle(color: Colors.white)),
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
              decoration: BoxDecoration(color: active ? const Color(0xFFFFD700) : Colors.white, shape: BoxShape.circle),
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
                      Text(roomName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
                      Text("$followers Followers - $seatCount Seat - ${isLocked ? 'Locked' : 'Unlocked'}", style: const TextStyle(color: Colors.white70, fontSize: 11, decoration: TextDecoration.none)),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () { setState(() { isFollowed = !isFollowed; followers += isFollowed ? 1 : -1; }); },
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7), decoration: BoxDecoration(color: isFollowed ? Colors.white : const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)), child: Text(isFollowed ? "Following" : "+ Follow", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, decoration: TextDecoration.none))),
                ),
                const SizedBox(width: 8),
                for (var g in topGifters)
                  GestureDetector(
                    onTap: () => openGifter(g),
                    child: Container(margin: const EdgeInsets.only(left: 4), child: CircleAvatar(radius: 15, backgroundColor: Colors.orange, child: Text(g, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none)))),
                  ),
              ],
            ),
          ),
          if (pkOn)
            Positioned(
              top: 60, left: 12, right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                child: Center(child: Text("PK LIVE - ${(pkSeconds ~/ 60).toString().padLeft(2, '0')}:${(pkSeconds % 60).toString().padLeft(2, '0')}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none))),
              ),
            ),
          Positioned(
            right: 12,
            top: MediaQuery.of(context).size.height * 0.52,
            child: SizedBox(
              height: 130,
              child: ListView.builder(
                itemCount: chats.length,
                itemBuilder: (c, i) {
                  var ch = chats[i];
                  String dpTxt = (ch["dp"] ?? "Y").toString();
                  String msgTxt = (ch["msg"] ?? "").toString();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 12, backgroundColor: const Color(0xFFFFD700), child: Text(dpTxt, style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold))),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(15)),
                          child: Text(msgTxt, style: const TextStyle(color: Colors.white, fontSize: 13, decoration: TextDecoration.none)),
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
              left: 0, right: 0,
              child: Center(
                child: AnimatedBuilder(
                  animation: dance,
                  builder: (c, ch) {
                    double t = dance.value;
                    return Transform.translate(offset: Offset(0, -20 + (t * 20)), child: Transform.rotate(angle: 0.2 * (t - 0.5), child: Text(seatEmoji!, style: const TextStyle(fontSize: 95, decoration: TextDecoration.none))));
                  },
                ),
              ),
            ),
          if (flyingGift != null)
            Positioned(
              bottom: 250, left: 0, right: 0,
              child: Center(child: Text(flyingGift!, style: const TextStyle(fontSize: 60, decoration: TextDecoration.none))),
            ),
          if (flyingGift != null)
            Positioned(
              bottom: 180, left: 0, right: 0,
              child: Center(child: Text("MEGA GIFT!", style: const TextStyle(color: Colors.yellow, fontSize: 28, fontWeight: FontWeight.bold, decoration: TextDecoration.none))),
            ),
          Positioned(
            left: 10, right: 10, bottom: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.75), borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  btn("💬", "Chat", openChat),
                  btn(micOn ? "🎤" : "🔇", "Mic", () => setState(() { micOn = !micOn; }), active: micOn),
                  btn("😀", "Emoji", openEmoji),
                  btn("🎁", "Gift", openGift),
                  btn("⚔️", "PK", openPK, active: pkOn),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}