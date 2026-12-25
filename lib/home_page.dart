import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'room_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? roomDp;
  bool isFollowing = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final dp = p.getString('room_dp');
    if (dp != null && File(dp).existsSync()) setState(() => roomDp = File(dp));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0033),
      appBar: AppBar(backgroundColor: const Color(0xFF1A0033), title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: const [Icon(Icons.notifications, color: Colors.white), SizedBox(width: 12)]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room'))).then((_) => _load()),
          child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF2A0A4A), borderRadius: BorderRadius.circular(16)), child: Row(children: [
            Container(width: 56, height: 56, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.purple, image: roomDp != null ? DecorationImage(image: FileImage(roomDp!), fit: BoxFit.cover) : null), child: roomDp == null ? const Icon(Icons.person, color: Colors.white, size: 30) : null),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Mahfil Room", style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text("ID: 7767 - Live • 4 online", style: TextStyle(color: Colors.white70))])),
            GestureDetector(onTap: () => setState(() => isFollowing = !isFollowing), child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: isFollowing ? Colors.grey : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(isFollowing ? "Following" : "Follow", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
          ])),
        ),
      ]),
    );
  }
}