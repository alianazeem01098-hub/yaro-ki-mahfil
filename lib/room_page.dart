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
  String roomDp = "";
  String roomBg = "";
  String profileDp = "";
  int mySeat = -1;
  int myCoins = 100;
  List<String> chats = ["Ayesha: Hi sab", "Bilal: Kya haal hai"];
  TextEditingController c = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    roomDp = p.getString("room_dp_${widget.title}") ?? "";
    roomBg = p.getString("room_bg_${widget.title}") ?? "";
    profileDp = p.getString("my_profile_dp") ?? "";
    mySeat = p.getInt("room_seat_${widget.title}") ?? -1;
    myCoins = int.tryParse(p.getString("my_coins") ?? "100") ?? 100;

    // FIX 1 - Agar is Room ki DP / BG khaali hai to pichli wali le aao
    if (roomDp.isEmpty) {
      roomDp = p.getString("last_room_dp") ?? "";
    }
    if (roomBg.isEmpty) {
      roomBg = p.getString("last_room_bg") ?? "";
    }

    // FIX 2 - Room ka Chat bhi wapas layenge
    List<String>? savedChats = p.getStringList("room_chats_${widget.title}");
    if (savedChats != null && savedChats.isNotEmpty) {
      chats = savedChats;
    }

    if (profileDp.isNotEmpty) {
      UserData.dpFile.value = File(profileDp);
    }
    setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("room_dp_${widget.title}", roomDp);
    await p.setString("room_bg_${widget.title}", roomBg);
    await p.setInt("room_seat_${widget.title}", mySeat);
    await p.setString("my_coins", myCoins.toString());
    await p.setStringList("room_chats_${widget.title}", chats);

    // FIX 3 - Pakka Save - Naam kuch bhi ho, DP / BG rahega
    if (roomDp.isNotEmpty) {
      await p.setString("last_room_dp", roomDp);
    }
    if (roomBg.isNotEmpty) {
      await p.setString("last_room_bg", roomBg);
    }
  }

  Future<void> _pickDp() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    roomDp = img.path;
    setState(() {});
    await _save();
  }

  Future<void> _pickBg() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    roomBg = img.path;
    setState(() {});
    await _save();
  }

  void _showGift() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text("Gift Bhejo - Coins: $myCoins"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Text("🌹", style: TextStyle(fontSize: 26)),
                title: const Text("Rose"),
                trailing: const Text("5 Coins"),
                onTap: () { _sendGift("Rose", "🌹", 5); },
              ),
              ListTile(
                leading: const Text("❤️", style: TextStyle(fontSize: 26)),
                title: const Text("Heart"),
                trailing: const Text("10 Coins"),
                onTap: () { _sendGift("Heart", "❤️", 10); },
              ),
              ListTile(
                leading: const Text("🎁", style: TextStyle(fontSize: 26)),
                title: const Text("Gift Box"),
                trailing: const Text("20 Coins"),
                onTap: () { _sendGift("Gift Box", "🎁", 20); },
              ),
              ListTile(
                leading: const Text("👑", style: TextStyle(fontSize: 26)),
                title: const Text("Crown"),
                trailing: const Text("50 Coins"),
                onTap: () { _sendGift("Crown", "👑", 50); },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _sendGift(String name, String emoji, int cost) async {
    Navigator.pop(context);
    if (myCoins < cost) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Coins kam hai! Event me Spin karke jeeto")),
      );
      return;
    }
    myCoins = myCoins - cost;
    chats.add("Me ne $name Gift bheja $emoji");
    setState(() {});
    await _save();
  }

  Widget _seatWidget(int i) {
    bool isMe = mySeat == i;
    return GestureDetector(
      onTap: () async {
        if (isMe) {
          mySeat = -1;
        } else {
          mySeat = i;
        }
        setState(() {});
        await _save();
      },
      child: Column(
        children: [
          isMe
              ? UserDP(size: 52)
              : const CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: Colors.white),
                ),
          const SizedBox(height: 4),
          Text(isMe ? "Tum" : "Seat ${i + 1}", style: const TextStyle(color: Colors.white, fontSize: 12)),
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
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text("$myCoins Coins", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
            ),
          ),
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
              image: roomBg.isNotEmpty
                  ? DecorationImage(image: FileImage(File(roomBg)), fit: BoxFit.cover)
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _pickDp,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundImage: roomDp.isNotEmpty ? FileImage(File(roomDp)) : null,
                    backgroundColor: Colors.white,
                    child: roomDp.isEmpty
                        ? const Icon(Icons.groups, size: 40, color: Colors.purple)
                        : null,
                  ),
                ),
                const SizedBox(height: 8),
                Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text("Seats - Seat pe click karo, Profile DP dikhegi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [_seatWidget(0), _seatWidget(1), _seatWidget(2), _seatWidget(3)],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [_seatWidget(4), _seatWidget(5), _seatWidget(6), _seatWidget(7)],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: chats.length,
              itemBuilder: (ctx, i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
                    child: Text(chats[i], style: const TextStyle(color: Colors.white)),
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
                    controller: c,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Type karo...",
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () async {
                    if (c.text.trim().isEmpty) return;
                    setState(() { chats.add("Me: ${c.text.trim()}"); });
                    c.clear();
                    await _save();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                    child: const Icon(Icons.send, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}