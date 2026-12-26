import 'package:flutter/material.dart';
import 'room_page.dart';

class LivePage extends StatelessWidget {
  const LivePage({super.key});
  final List<String> lives = const ["Live Room 1", "Live Room 2", "Live Room 3"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Live", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lives.length,
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: lives[i]))),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              const CircleAvatar(radius: 28, backgroundColor: Colors.red, child: Icon(Icons.live_tv, color: Colors.white)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(lives[i], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const Text("LIVE - 120 watching", style: TextStyle(color: Colors.red)),
              ])),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ]),
          ),
        ),
      ),
    );
  }
}