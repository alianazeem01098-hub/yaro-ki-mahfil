import 'package:flutter/material.dart';
import 'room_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final List<String> rooms = const ["Yaro Ki Mahfil", "Dost Room", "Family Room", "Music Room"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Welcome, love kush", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text("Aaj ki mahfil me aao", style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 16),
          const Text("Live Rooms", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...rooms.map((r) => GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: r))),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(children: [
                    const CircleAvatar(backgroundColor: Colors.purple, child: Icon(Icons.mic, color: Colors.white)),
                    const SizedBox(width: 12),
                    Expanded(child: Text(r, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                    const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  ]),
                ),
              )),
        ],
      ),
    );
  }
}