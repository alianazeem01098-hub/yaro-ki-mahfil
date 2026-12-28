import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'user_data.dart';

class RoomPage extends StatefulWidget {
  final String title;
  const RoomPage({super.key, required this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  int myCoins = 100;
  String roomDp = "";
  String roomBg = "";
  List<String> chats = [];
  List<bool> seats = List.filled(8, false);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    myCoins = p.getInt("my_coins_${widget.title}") ?? 100;
    roomDp = p.getString("room_dp_${widget.title}") ?? "";
    roomBg = p.getString("room_bg_${widget.title}") ?? "";
    chats = p.getStringList("room_chats_${widget.title}") ?? [];
    List<String> s = p.getStringList("room_seats_${widget.title}") ?? [];
    if (s.length == 8) seats = s.map((e) => e == "1").toList();
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt("my_coins_${widget.title}", myCoins);
    await p.setString("room_dp_${widget.title}", roomDp);
    await p.setString("room_bg_${widget.title}", roomBg);
    await p.setStringList("room_chats_${widget.title}", chats);
    await p.setStringList("room_seats_${widget.title}", seats.map((e) => e ? "1" : "0").toList());
  }

  Future<void> _pickDp() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    setState(() => roomDp = img.path);
    await _save();
  }

  Future<void> _pickBg() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    setState(() => roomBg = img.path);
    await _save();
  }

  void _showGift() {
    List<String> gifts = ["🌹", "❤️", "🎁", "👑", "💎"];
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B38),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Gift Bhejo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: gifts.map((g) => GestureDetector(
                onTap: () async {
                  Navigator.pop(context);
                  setState(() {
                    chats.add("Me: Gift bheja $g");
                    myCoins += 10;
                  });
                  await _save();
                },
                child: Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)), child: Center(child: Text(g, style: const TextStyle(fontSize: 28)))),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // FIX - Seat pe baithe ho to teri Profile wali DP aayegi, khali hai to + dikhega
  Widget _seatWidget(int i) {
    bool occupied = seats[i];
    return GestureDetector(
      onTap: () async {
        setState(() => seats[i] = !seats[i]);
        await _save();
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(color: const Color(0xFFFFD700), shape: BoxShape.circle, border: Border.all(color: Colors.white24)),
            child: occupied
                ? UserDP(size: 56)
                : const CircleAvatar(radius: 28, backgroundColor: Color(0xFF2A1650), child: Icon(Icons.add, color: Colors.white54)),
          ),
          const SizedBox(height: 4),
          Text(occupied ? UserData.name.value : "Khali", style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: Text(widget.title, style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
        actions: [
          Center(child: Padding(padding: const EdgeInsets.only(right: 8), child: Text("$myCoins Coins", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)))),
          IconButton(onPressed: _pickBg, icon: const Icon(Icons.wallpaper, color: Colors.white)),
          IconButton(onPressed: _showGift, icon: const Icon(Icons.card_giftcard, color: Color(0xFFFFD700))),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF2A1650),
              border: Border.all(color: const Color(0xFFFFD700)),
              image: roomBg.isNotEmpty ? DecorationImage(image: FileImage(File(roomBg)), fit: BoxFit.cover) : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _pickDp,
                  // FIX - Upar Room DP ki jagah ab teri Profile wali DP aayegi
                  child: UserDP(size: 80),
                ),
                const SizedBox(height: 8),
                Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text("Seats - Seat pe click karo, Profile DP dikhegi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_seatWidget(0), _seatWidget(1), _seatWidget(2), _seatWidget(3)]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_seatWidget(4), _seatWidget(5), _seatWidget(6), _seatWidget(7)]),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: chats.length,
              itemBuilder: (ctx, i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // FIX - Chat me bhi teri Profile wali DP aayegi
                      UserDP(size: 30),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
                          child: Text(chats[i], style: const TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: TextEditingController(),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Type karo...",
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                    ),
                    onSubmitted: (v) async {
                      if (v.trim().isEmpty) return;
                      setState(() => chats.add("Me: ${v.trim()}"));
                      await _save();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () async {
                    setState(() => chats.add("Me: Hi 👋"));
                    await _save();
                  },
                  child: Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: const Icon(Icons.send, color: Colors.black)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}