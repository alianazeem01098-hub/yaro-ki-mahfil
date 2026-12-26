import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'room_page.dart';

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  final joinCtrl = TextEditingController();
  String myName = "Love Kush";
  String myId = "7767";
  String myRoomId = "";

  // Live Rooms - abhi ye list dikhegi
  // Baad me Firebase aane pe ye asli Live Rooms ban jayenge
  List<Map<String, String>> liveRooms = [
    {"title": "Mahfil Room", "host": "Love Kush", "id": "7767", "watch": "4"},
    {"title": "Yaro Wali Baat", "host": "Ayesha", "id": "1002", "watch": "986"},
    {"title": "Gaming Zone", "host": "Hamza", "id": "1003", "watch": "1.2k"},
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      myName = p.getString('my_profile_name') ?? "Love Kush";
      myId = p.getString('my_profile_id') ?? "7767";
      myRoomId = p.getString('my_room_id') ?? "";
      if (myRoomId.isEmpty) {
        myRoomId = "ROOM-$myId";
        p.setString('my_room_id', myRoomId);
      }
    });
  }

  void _joinById() {
    final code = joinCtrl.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Pehle Room ID likho")));
      return;
    }
    // Room ID se Room khulega - purana Room design hi khulega
    Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: 'Room $code')));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Room $code me ja rahe ho...")));
  }

  void _createMyRoom() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room')));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Tera Room ban gaya - ID: $myRoomId - Ye ID dosto ko bhej de")));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("Live", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
        const Text("Abhi live hai, join kar le", style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 12),

        // Mera Room ID Card - Naya, purana design same hai
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFF2A0A4A), borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Tera Room - $myName", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text("Teri Room ID: $myRoomId", style: const TextStyle(color: Colors.white70)),
              const Text("Ye ID dosto ko bhej de, wo isse Join karenge", style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _createMyRoom,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: const Text("Mera Room Khol - Live Jao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Room ID se Join Karo - Naya
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Room ID se Join Karo", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: joinCtrl,
                      decoration: InputDecoration(hintText: "Jaise - ROOM-7767 ya 1002", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _joinById,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16)),
                    child: const Text("Join", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text("Live Rooms", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 10),

        // Live Rooms List - Purana design same rakha hai
        for (var r in liveRooms)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Container(width: 60, height: 60, decoration: const BoxDecoration(color: Colors.purple, shape: BoxShape.circle), child: const Icon(Icons.person, color: Colors.white, size: 30)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r["title"]!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("${r["host"]!} • ID: ${r["id"]!} • ${r["watch"]!} watching", style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: r["title"]!)));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                  child: const Text("Join", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}