import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final TextEditingController c = TextEditingController();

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
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("room_dp_${widget.title}", roomDp);
    await p.setString("room_bg_${widget.title}", roomBg);
    await p.setInt("room_seat_${widget.title}", mySeat);
    await p.setString("my_coins", myCoins.toString());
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

  Future<void> _showGift() async {
    final gifts = [{"e": "🌹", "n": "Rose", "c": 5}, {"e": "❤️", "n": "Heart", "c": 10}, {"e": "🎁", "n": "Gift Box", "c": 20}, {"e": "👑", "n": "Crown", "c": 50}];
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("Gift Bhejo - Coins: $myCoins"),
      content: Column(mainAxisSize: MainAxisSize.min, children: gifts.map((g) => ListTile(leading: Text(g["e"] as String, style: const TextStyle(fontSize: 26)), title: Text(g["n"] as String), trailing: Text("${g["c"]} 🪙"), onTap: () async { final cost = g["c"] as int; if (myCoins < cost) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coins kam hai! Event me Spin karke jeeto"))); return; } setState(() { myCoins -= cost; chats.add("Me ne ${g["n"]} Gift bheja ${g["e"]}"); }); await _save(); Navigator.pop(context); })).toList()),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: Text(widget.title, style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)), actions: [Center(child: Padding(padding: const EdgeInsets.only(right: 8), child: Text("$myCoins 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)))), IconButton(onPressed: _pickBg, icon: const Icon(Icons.wallpaper, color: Colors.white)), IconButton(onPressed: _showGift, icon: const Icon(Icons.card_giftcard, color: Color(0xFFFFD700)))]),
      body: Column(children: [
        Container(height: 200, width: double.infinity, decoration: BoxDecoration(color: const Color(0xFF2A1650), image: roomBg.isNotEmpty ? DecorationImage(image: FileImage(File(roomBg)), fit: BoxFit.cover) : null, border: Border.all(color: const Color(0xFFFFD700))), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [GestureDetector(onTap: _pickDp, child: CircleAvatar(radius: 40, backgroundImage: roomDp.isNotEmpty ? FileImage(File(roomDp)) : null, backgroundColor: Colors.white, child: roomDp.isEmpty ? const Icon(Icons.groups, size: 40, color: Colors.purple) : null)), const SizedBox(height: 8), Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))])),
        const SizedBox(height: 10),
        const Text("Seats - Seat pe click karo, Profile DP dikhegi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: List.generate(4, (i) => GestureDetector(onTap: () async { setState(() => mySeat = mySeat == i ? -1 : i); await _save(); }, child: Column(children: [CircleAvatar(radius: 26, backgroundImage: mySeat == i && profileDp.isNotEmpty ? FileImage(File(profileDp)) : null, backgroundColor: mySeat == i ? const Color(0xFFFFD700) : Colors.white24, child: mySeat == i && profileDp.isNotEmpty ? null : Icon(Icons.person, color: mySeat == i ? Colors.black : Colors.white)), Text(mySeat == i ? "Tum" : "Seat ${i + 1}", style: const TextStyle(color: Colors.white, fontSize: 12))])))),
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: chats.length, itemBuilder: