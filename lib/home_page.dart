import 'package:flutter/material.dart';
import 'room_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0033),
      appBar: AppBar(backgroundColor: const Color(0xFF1A0033), title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: const [Icon(Icons.notifications, color: Colors.white), SizedBox(width: 12)]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room'))),
          child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF2A0A4A), borderRadius: BorderRadius.circular(16)), child: Row(children: [
            const CircleAvatar(radius: 28, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white, size: 30)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Mahfil Room", style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text("ID: 7767 - Live • 4 online", style: TextStyle(color: Colors.white70))])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(20)), child: const Text("Join", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          ])),
        ),
      ]),
    );
  }
}