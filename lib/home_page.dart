import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Fake Room hata diye - ab khali hai, jo banayega wahi aayega
  List<Map<String, dynamic>> rooms = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    String saved = p.getString("all_rooms") ?? "";
    if (saved.isNotEmpty) {
      try {
        List decoded = jsonDecode(saved);
        rooms = decoded.map((e) => {
          "name": e["name"],
          "dp": e["dp"],
          "emoji": e["emoji"],
          "owner": e["owner"],
          "followed": e["followed"] ?? false,
          "online": e["online"] ?? 1,
        }).toList();
      } catch (_) {}
    }
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("all_rooms", jsonEncode(rooms));
  }

  Future<void> _createRoom() async {
    TextEditingController nameC = TextEditingController();
    File? dpFile;
    String emoji = "🎤";
    List<String> emojis = ["🎤", "❤️", "🌙", "👑", "🎧", "🔥", "💎", "🎵"];
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          backgroundColor: const Color(0xFF1A0B30),
          title: const Text("Naya Room Banao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () async {
                    final XFile? f = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
                    if (f != null) setD(() => dpFile = File(f.path));
                  },
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: const Color(0xFFFFD700),
                    backgroundImage: dpFile != null ? FileImage(dpFile!) : null,
                    child: dpFile == null ? Text(emoji, style: const TextStyle(fontSize: 28, decoration: TextDecoration.none)) : null,
                  ),
                ),
                const SizedBox(height: 6),
                const Text("Room DP - Gallery se", style: TextStyle(color: Colors.white60, fontSize: 12)),
                const SizedBox(height: 12),
                TextField(
                  controller: nameC,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Room ka naam likho",
                    hintStyle: const TextStyle(color: Colors.white38),
                    filled: true,
                    fillColor: Colors.white10,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),
                const Align(alignment: Alignment.centerLeft, child: Text("Ya Emoji chuno", style: TextStyle(color: Colors.white60, fontSize: 12))),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: emojis.map((e) => GestureDetector(
                    onTap: () => setD(() => emoji = e),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: emoji == e ? const Color(0xFFFFD700) : Colors.white10,
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: Text(e, style: const TextStyle(fontSize: 20, decoration: TextDecoration.none))),
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel", style: TextStyle(color: Colors.white60))),
            ElevatedButton(
              onPressed: () async {
                if (nameC.text.trim().isEmpty) return;
                setState(() {
                  rooms.insert(0, {
                    "name": nameC.text.trim(),
                    "dp": dpFile?.path ?? "",
                    "emoji": emoji,
                    "owner": "Yaar",
                    "followed": false,
                    "online": 1,
                  });
                });
                await _save();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)),
              child: const Text("Banao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var followed = rooms.where((r) => r["followed"] == true).toList();
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _createRoom,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)),
                child: const Text("+ Room Banao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Followed Rooms", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            followed.isEmpty
                ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                    child: const Text("Abhi koi Followed Room nahi hai\nNeeche se kisi Room ko Follow karo, wo yahan aayega", style: TextStyle(color: Colors.white60, fontSize: 13)),
                  )
                : SizedBox(
                    height: 110,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: followed.length,
                      itemBuilder: (c, i) {
                        var r = followed[i];
                        String dp = r["dp"] as String;
                        return Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 32,
                                    backgroundColor: const Color(0xFFFFD700),
                                    backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null,
                                    child: dp.isEmpty ? Text(r["emoji"], style: const TextStyle(fontSize: 26, decoration: TextDecoration.none)) : null,
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                                      child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                width: 70,
                                child: Text(r["name"], textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
            const SizedBox(height: 18),
            const Text("Sabke Live Rooms", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 4),
            const Text("Jo bhi App Download karke Room banayega, wo apne aap yahan aayega", style: TextStyle(color: Colors.white60, fontSize: 12)),
            const SizedBox(height: 12),
            rooms.isEmpty
                ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(18)),
                    child: const Column(
                      children: [
                        Text("🎤", style: TextStyle(fontSize: 40, decoration: TextDecoration.none)),
                        SizedBox(height: 10),
                        Text("Abhi koi Live Room nahi hai", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
                        SizedBox(height: 4),
                        Text("Upar + Room Banao dabake pehla Room banao", textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
                      ],
                    ),
                  )
                : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: rooms.length,
                    itemBuilder: (c, i) {
                      var r = rooms[i];
                      String dp = r["dp"] as String;
                      bool followedNow = r["followed"] == true;
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(18)),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 42,
                                  backgroundColor: const Color(0xFFFFD700),
                                  backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null,
                                  child: dp.isEmpty ? Text(r["emoji"], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none)) : null,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                                    child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(r["name"], textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 2),
                            Text("${r["owner"]} • ${r["online"]} Online", style: const TextStyle(color: Colors.white60, fontSize: 12)),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)),
                                    child: const Center(child: Text("Room Me Jao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12))),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () async {
                                    setState(() {
                                      rooms[i]["followed"] = !followedNow;
                                    });
                                    await _save();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(color: followedNow ? Colors.white : Colors.white24, shape: BoxShape.circle),
                                    child: Icon(followedNow ? Icons.check : Icons.add, size: 14, color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createRoom,
        backgroundColor: const Color(0xFFFFD700),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}