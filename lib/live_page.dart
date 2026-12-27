import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  String coins = "100";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    coins = p.getString("my_coins") ?? "100";
    if (mounted) setState(() {});
  }

  final List<Map<String, String>> lives = const [
    {"name": "Yaro Ki Mahfil - LIVE", "host": "love kush", "viewers": "12"},
    {"name": "Music Night - LIVE", "host": "Ayesha", "viewers": "25"},
    {"name": "Family Time - LIVE", "host": "Bilal", "viewers": "8"},
    {"name": "Fun Talk - LIVE", "host": "Noor", "viewers": "15"},
  ];

  void joinZego(String roomName) {
    String roomID = roomName.replaceAll(" ", "_").replaceAll("-", "_").toLowerCase();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ZegoUIKitPrebuiltLiveAudioRoom(
          appID: 542867046,
          appSign: "030e8cf7dbc674f8377c943f3c43a20b29aff8a02a4a0aba7d9a6bb3c60654c1",
          userID: "user_${DateTime.now().millisecondsSinceEpoch}",
          userName: "Yaar",
          roomID: roomID,
          config: ZegoUIKitPrebuiltLiveAudioRoomConfig(),
        ),
      ),
    ).then((_) => _load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: const Text("MEGA LIVE GALA", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)), actions: [Center(child: Padding(padding: const EdgeInsets.only(right: 16), child: Text("$coins 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))))]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFFFD700))),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("🔥 MEGA LIVE GALA", style: TextStyle(color: Color(0xFFFFD700), fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text("Aaj ki sabse badi mahfil yahi hai", style: TextStyle(color: Colors.white)),
                SizedBox(height: 6),
                Text("Live Rooms me jao, Seat pe baitho, Chat karo", style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text("Abhi Live Hai", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...lives.map((l) => GestureDetector(
                onTap: () => joinZego(l["name"]!),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white24)),
                  child: Row(children: [
                    Stack(children: [const CircleAvatar(radius: 26, backgroundColor: Color(0xFFFFD700), child: Icon(Icons.mic, color: Colors.black)), Positioned(right: 0, bottom: 0, child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)))]),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l["name"]!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Host: ${l["host"]} • ${l["viewers"]} dekh rahe hai", style: const TextStyle(color: Colors.white70, fontSize: 12))])),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)), child: const Text("JOIN", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
                  ]),
                ),
              )),
        ],
      ),
    );
  }
}