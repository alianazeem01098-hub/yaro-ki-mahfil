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
  String myName = "Love Kush";
  String myId = "7767";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final dp = p.getString('my_profile_dp');
    setState(() {
      myName = p.getString('my_profile_name') ?? "Love Kush";
      myId = p.getString('my_profile_id') ?? "7767";
      if (dp != null && File(dp).existsSync()) roomDp = File(dp);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0033),
      appBar: AppBar(backgroundColor: const Color(0xFF1A0033), title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: const [Icon(Icons.notifications, color: Colors.white), SizedBox(width: 12)]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            CircleAvatar(radius: 26, backgroundColor: Colors.white, backgroundImage: roomDp != null ? FileImage(roomDp!) : null, child: roomDp == null ? const Icon(Icons.person, color: Colors.purple) : null),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Welcome, $myName 👋", style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
              Text("Teri ID: $myId", style: const TextStyle(color: Colors.white70)),
            ])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)), child: const Text("● Online", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
          ]),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room'))).then((_) => _load()),
          child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF2A0A4A), borderRadius: BorderRadius.circular(16)), child: Row(children: [
            Container(width: 56, height: 56, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.purple, image: roomDp != null ? DecorationImage(image: FileImage(roomDp!), fit: BoxFit.cover) : null), child: roomDp == null ? const Icon(Icons.person, color: Colors.white, size: 30) : null),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Mahfil Room", style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text("ID: $myId - Live • 4 online", style: const TextStyle(color: Colors.white70))])),
            GestureDetector(onTap: () => setState(() => isFollowing = !isFollowing), child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: isFollowing ? Colors.grey : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(isFollowing ? "Following" : "Follow", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
          ])),
        ),
      ]),
    );
  }
}