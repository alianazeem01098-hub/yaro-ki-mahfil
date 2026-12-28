import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'emoji_room_page.dart';
import 'user_data.dart';
import 'room_entry.dart';
import 'dart:async';

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  String coins = "100";
  String roomName = "Yaro Ki Mahfil";
  bool _showPanther = false;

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

  void joinZego(String roomName) {
    // Pehle panther dikhega 5 sec - teri wali video
    setState(() => _showPanther = true);

    Timer(Duration(seconds: 5), () {
      if (!mounted) return;
      setState(() => _showPanther = false);

      String roomID = roomName.replaceAll(" ", "_").replaceAll("-", "_").toLowerCase();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EmojiRoomPage(roomID: roomID),
        ),
      ).then((_) => _load());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text(
          "MEGA LIVE GALA",
          style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold),
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                "$coins 🪙",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GestureDetector(
                onTap: () => joinZego(roomName),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A1650),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFD700),
                          shape: BoxShape.circle,
                        ),
                        // FIX - Yahan ab teri Profile wali DP aayegi, 💎 nahi
                        child: UserDP(size: 60),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              roomName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              "Touch karo - Room khulega",
                              style: TextStyle(color: Colors.white60, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD700),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Room",
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Teri wali panther video - 5 sec ke liye, transparent
          // Seat wale log nahi chhupenge, kaala background hat jayega
          if (_showPanther) RoomEntryPanther(),
        ],
      ),
    );
  }
}