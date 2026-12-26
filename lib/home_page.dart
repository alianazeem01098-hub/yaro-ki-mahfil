import 'package:flutter/material.dart';
import 'room_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final List<Map<String, String>> rooms = const [
    {"name": "Yaro Ki Mahfil", "members": "12 Online"},
    {"name": "Dost Room", "members": "8 Online"},
    {"name": "Family Room", "members": "6 Online"},
    {"name": "Music Room", "members": "10 Online"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFFFD700))),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Welcome, love kush", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text("Aaj ki mahfil me aao", style: TextStyle(color: Colors.white70)),
              SizedBox(height: 12),
              Row(children: [CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 8), CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 8), CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 8), Text("+9 Seat", style: TextStyle(color: Color(0xFFFFD700)))]),
            ]),
          ),
          const SizedBox(height: 16),
          const Text("Live Rooms", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...rooms.map((r) => GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: r["name"]!))),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white24)),
                  child: Row(children: [
                    const CircleAvatar(backgroundColor: Color(0xFFFFD700), child: Icon(Icons.mic, color: Colors.black)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(r["name"]!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)), Text(r["members"]!, style: const TextStyle(color: Colors.white70))])),
                    const Text("JOIN", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                  ]),
                ),
              )),
        ],
      ),
    );
  }
}