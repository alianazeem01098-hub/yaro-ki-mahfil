import 'package:flutter/material.dart';
import 'room_page.dart';

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  final lives = [
    {"name": "Yaar Live 1", "host": "love kush", "viewers": "1.2k", "color": Colors.pink},
    {"name": "Mahfil Night", "host": "Ayesha", "viewers": "856", "color": Colors.purple},
    {"name": "Singing Room", "host": "Bilal", "viewers": "2.1k", "color": Colors.orange},
    {"name": "Chai Pe Charcha", "host": "Noor", "viewers": "540", "color": Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Live", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(20)),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.live_tv, size: 50, color: Colors.white),
                  SizedBox(height: 8),
                  Text("LIVE - Yaar bol raha hai", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("Abhi join karo", style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text("Aur Live Wale", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...lives.map((l) => GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: l["name"] as String))),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      CircleAvatar(radius: 28, backgroundColor: l["color"] as Color, child: const Icon(Icons.person, color: Colors.white)),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l["name"] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text("Host: ${l["host"]} • ${l["viewers"]} dekh rahe hai", style: const TextStyle(color: Colors.grey))])),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)), child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}