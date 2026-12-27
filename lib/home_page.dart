import 'package:flutter/material.dart';
import 'room_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Upar - Follow wale rooms - bade gole
  List<Map<String, String>> followed = [
    {"name": "Yaro Ki Mahfil", "dp": "🎤", "members": "12 Online"},
    {"name": "Dost Room", "dp": "❤️", "members": "8 Online"},
    {"name": "Family Room", "dp": "🌙", "members": "6 Online"},
  ];

  // Neeche - sabke rooms - jo bhi room banayega yaha aayega
  List<Map<String, String>> rooms = [
    {"name": "Yaro Ki Mahfil", "dp": "🎤", "members": "12 Online", "host": "Aman"},
    {"name": "Dost Room", "dp": "❤️", "members": "8 Online", "host": "Simran"},
    {"name": "Family Room", "dp": "👑", "members": "6 Online", "host": "Rahul"},
    {"name": "Music Room", "dp": "🎧", "members": "10 Online", "host": "Priya"},
    {"name": "Masti Room", "dp": "🔥", "members": "15 Online", "host": "Vikash"},
    {"name": "Shayari Room", "dp": "🌹", "members": "9 Online", "host": "Neha"},
  ];

  void openRoom(String name) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: name)));
  }

  void createRoom() {
    TextEditingController nameC = TextEditingController();
    String selDP = "🎤";
    List<String> dps = ["🎤", "🔥", "👑", "🌹", "⭐", "💎", "🦁", "🎧", "❤️", "🌙"];
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(builder: (c, setM) => Padding(padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(c).viewInsets.bottom + 16),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Apna Room Banao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 19)),
          const SizedBox(height: 14),
          const Text("Room Ka Naam", style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          TextField(controller: nameC, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: "Room ka naam likho", hintStyle: const TextStyle(color: Colors.white38), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
          const SizedBox(height: 14),
          const Text("Room DP Chuno", style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [for (var d in dps) GestureDetector(onTap: () { setM(() { selDP = d; }); }, child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: selDP == d ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle), child: Text(d, style: const TextStyle(fontSize: 22, decoration: TextDecoration.none))))]),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {
            if (nameC.text.trim().isEmpty) return;
            var nr = {"name": nameC.text.trim(), "dp": selDP, "members": "1 Online", "host": "Tum"};
            setState(() { rooms.insert(0, nr); followed.insert(0, nr); });
            Navigator.pop(context);
            openRoom(nr["name"]!);
          }, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700), padding: const EdgeInsets.symmetric(vertical: 14)), child: const Text("Room Banao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)))),
          const SizedBox(height: 10),
        ]))));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Followed Rooms", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
            GestureDetector(onTap: createRoom, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)), child: const Text("+ Room Banao", style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)))),
          ]),
          const SizedBox(height: 12),
          SizedBox(
            height: 92,
            child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: followed.length, itemBuilder: (c, i) {
              var r = followed[i];
              return GestureDetector(
                onTap: () => openRoom(r["name"]!),
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Column(children: [
                    Stack(children: [
                      Container(padding: const EdgeInsets.all(3), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: CircleAvatar(radius: 30, backgroundColor: const Color(0xFF2A1650), child: Text(r["dp"]!, style: const TextStyle(fontSize: 28, decoration: TextDecoration.none)))),
                      Positioned(bottom: 2, right: 2, child: Container(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)), child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold)))),
                    ]),
                    const SizedBox(height: 4),
                    SizedBox(width: 68, child: Text(r["name"]!, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 11))),
                  ]),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          const Text("Sabke Live Rooms", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.85, crossAxisSpacing: 10, mainAxisSpacing: 10),
            itemCount: rooms.length,
            itemBuilder: (c, i) {
              var r = rooms[i];
              return GestureDetector(
                onTap: () => openRoom(r["name"]!),
                child: Container(
                  decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF2A1650), Color(0xFF4A1D6B)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(18)),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Stack(children: [
                      Container(padding: const EdgeInsets.all(3), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: CircleAvatar(radius: 38, backgroundColor: const Color(0xFF14082A), child: Text(r["dp"]!, style: const TextStyle(fontSize: 38, decoration: TextDecoration.none)))),
                      Positioned(bottom: 2, right: 0, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)), child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)))),
                    ]),
                    const SizedBox(height: 10),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(r["name"]!, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15))),
                    const SizedBox(height: 4),
                    Text("${r["host"]!} • ${r["members"]!}", style: const TextStyle(color: Colors.white60, fontSize: 11)),
                    const SizedBox(height: 10),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)), child: const Text("Room Me Jao", style: TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.bold))),
                  ]),
                ),
              );
            },
          ),
        ]),
      ),
    );
  }
}