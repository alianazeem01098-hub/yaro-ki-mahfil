import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RoomPage extends StatefulWidget {
  final String? title;
  const RoomPage({super.key, this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  File? hostDp;
  File? profileDp;
  File? bgImage;
  final ImagePicker _picker = ImagePicker();
  bool isFollowing = false;
  String roomName = "Mahfil Room";
  TextEditingController nameCtrl = TextEditingController(text: "Mahfil Room");
  Color bgColor = const Color(0xFF2A0A4A);
  int seatCount = 7;
  String selectedDownload = "Golden Frame";
  bool isMusicOn = false;
  String pkTime = "PK 02:45";

  // 8 Seat - null = Khali, "love kush" = Baitha hua
  List<String?> seats = ["love kush", null, null, null, null, null, null, null];

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final dpPath = prefs.getString('room_dp');
    final bgPath = prefs.getString('room_bg');
    final savedName = prefs.getString('room_name');
    final profPath = prefs.getString('my_profile_dp');
    if (dpPath != null && File(dpPath).existsSync()) setState(() => hostDp = File(dpPath));
    if (bgPath != null && File(bgPath).existsSync()) setState(() => bgImage = File(bgPath));
    if (profPath != null && File(profPath).existsSync()) setState(() => profileDp = File(profPath));
    if (savedName != null) setState(() { roomName = savedName; nameCtrl.text = savedName; });
  }

  Future<void> pickHostDp() async {
    final XFile? p = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (p != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('room_dp', p.path);
      setState(() => hostDp = File(p.path));
    }
  }

  Future<void> pickBg() async {
    final XFile? p = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (p != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('room_bg', p.path);
      setState(() => bgImage = File(p.path));
    }
  }

  void onSeatTap(int index) {
    if (seats[index] == null) {
      // Baithna
      setState(() => seats[index] = "love kush");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Seat pe baith gaye")));
    } else {
      // Uthna - Confirm
      showDialog(context: context, builder: (c) => AlertDialog(
        title: const Text("Seat se uthna hai?"),
        content: Text("${seats[index]} - Seat se uth jao?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Nahi")),
          ElevatedButton(onPressed: () { setState(() => seats[index] = null); Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Seat se uth gaye"))); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text("Haan, Utho", style: TextStyle(color: Colors.white))),
        ],
      ));
    }
  }

  void openSettings() {
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (c) => DraggableScrollableSheet(initialChildSize: 0.9, expand: false, builder: (_, ctrl) => SingleChildScrollView(controller: ctrl, padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Room Settings", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close, size: 28))]),
      const SizedBox(height: 20),
      const Text("Room Ka Naam", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      TextField(controller: nameCtrl, decoration: InputDecoration(hintText: "Mahfil Room", border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)))),
      const SizedBox(height: 12),
      ElevatedButton(onPressed: () async { final prefs = await SharedPreferences.getInstance(); await prefs.setString('room_name', nameCtrl.text); setState(() => roomName = nameCtrl.text); Navigator.pop(context); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text("Naam Save Karo", style: TextStyle(color: Colors.white))),
      const SizedBox(height: 20),
      const Text("Room DP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Row(children: [GestureDetector(onTap: pickHostDp, child: Container(width: 60, height: 60, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.purple, image: hostDp != null ? DecorationImage(image: FileImage(hostDp!), fit: BoxFit.cover) : null), child: hostDp == null ? const Icon(Icons.person, color: Colors.white, size: 30) : null)), const SizedBox(width: 12), ElevatedButton(onPressed: pickHostDp, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF3E8FF)), child: const Text("DP Badlo", style: TextStyle(color: Colors.purple)))]),
      const SizedBox(height: 20),
      const Text("Room Background", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Row(children: [_bgCircle(const Color(0xFF2A0A4A)), _bgCircle(Colors.black), _bgCircle(Colors.teal), _bgCircle(Colors.pink), _bgCircle(Colors.blue)]),
      const SizedBox(height: 10),
      ElevatedButton(onPressed: pickBg, child: const Text("Gallery Se Background Lo")),
      const SizedBox(height: 20),
      const Text("Seat Kam / Jyada", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      Row(children: [IconButton(onPressed: () { if (seatCount > 1) setState(() => seatCount--); }, icon: const Icon(Icons.remove_circle, color: Colors.purple, size: 30)), Text("$seatCount Seats", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), IconButton(onPressed: () => setState(() => seatCount++), icon: const Icon(Icons.add_circle, color: Colors.purple, size: 30))]),
      const SizedBox(height: 20),
      const Text("Download Kiya Hua - Mere Room Me Aayega", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Wrap(spacing: 10, runSpacing: 10, children: ["Golden Frame", "Party Lights", "Neon Lights Download", "VIP Frame Download"].map((e) => GestureDetector(onTap: () => setState(() => selectedDownload = e), child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: const Color(0xFFF3E8FF), border: Border.all(color: Colors.purple), borderRadius: BorderRadius.circular(10)), child: Text(e)))).toList()),
      const SizedBox(height: 20),
      const ListTile(leading: CircleAvatar(backgroundColor: Colors.purple, child: Icon(Icons.people, color: Colors.white)), title: Text("Member List", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("love kush (Host), Ayesha, Bilal, Noor")),
      const ListTile(leading: CircleAvatar(backgroundColor: Colors.purple, child: Icon(Icons.shield, color: Colors.white)), title: Text("Admin Dena", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("love kush ko Admin banao")),
    ]))));
  }

  Widget _bgCircle(Color c) {
    return GestureDetector(onTap: () => setState(() { bgColor = c; bgImage = null; }), child: Container(margin: const EdgeInsets.only(right: 10), width: 44, height: 44, decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: bgColor == c ? Colors.green : Colors.transparent, width: 3))));
  }

  Widget seatWidget(int index) {
    String? name = seats[index];
    bool isOccupied = name != null;
    File? dpToShow = isOccupied ? (profileDp ?? hostDp) : null;
    return Column(children: [
      GestureDetector(
        onTap: () => onSeatTap(index),
        child: Container(width: 72, height: 72, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: index == 0 ? Colors.yellow : Colors.orange, width: 3), gradient: dpToShow == null ? const LinearGradient(colors: [Color(0xFFFF6B9D), Color(0xFFFFA726)]) : null, image: dpToShow != null ? DecorationImage(image: FileImage(dpToShow), fit: BoxFit.cover) : null), child: dpToShow == null ? const Icon(Icons.add, color: Colors.white, size: 34) : null),
      ),
      const SizedBox(height: 6),
      Text(isOccupied ? name! : "Khali Seat", style: const TextStyle(color: Colors.white, fontSize: 13)),
      const SizedBox(height: 2),
      Text(isOccupied ? "Tap karke Utho" : "Tap karke Baitho", style: const TextStyle(color: Colors.white70, fontSize: 10)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(width: double.infinity, height: double.infinity, decoration: BoxDecoration(image: bgImage != null ? DecorationImage(image: FileImage(bgImage!), fit: BoxFit.cover) : null, gradient: bgImage == null ? LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [bgColor, const Color(0xFF4A0E6E)]) : null),
        child: SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), child: Row(children: [
            const Icon(Icons.arrow_back, color: Colors.white),
            const SizedBox(width: 10),
            GestureDetector(onTap: pickHostDp, child: Container(width: 46, height: 46, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: Colors.white, width: 2), image: hostDp != null ? DecorationImage(image: FileImage(hostDp!), fit: BoxFit.cover) : null), child: hostDp == null ? const Icon(Icons.person, color: Colors.purple) : null)),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(roomName, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), const Text("ID: 7767 - Live", style: TextStyle(color: Colors.white70, fontSize: 12))])),
            GestureDetector(onTap: openSettings, child: Container(width: 40, height: 40, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF00E676), border: Border.all(color: Colors.white, width: 2), image: profileDp != null ? DecorationImage(image: FileImage(profileDp!), fit: BoxFit.cover) : null), child: profileDp == null ? const Icon(Icons.check, color: Colors.black, size: 20) : null)),
          ])),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), child: Row(children: [
            const Text("Top Gifter:", style: TextStyle(color: Colors.white70)),
            const SizedBox(width: 6),
            Row(children: ["A", "S", "N"].map((e) => Container(margin: const EdgeInsets.only(right: 4), width: 28, height: 28, decoration: const BoxDecoration(color: Colors.amber, shape: BoxShape.circle), child: Center(child: Text(e, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))).toList()),
            const SizedBox(width: 8),
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)), child: Text(pkTime, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
            const SizedBox(width: 6),
            GestureDetector(onTap: () => setState(() => isMusicOn = !isMusicOn), child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: isMusicOn ? Colors.green : Colors.white.withOpacity(0.2), shape: BoxShape.circle), child: Icon(isMusicOn ? Icons.music_note : Icons.music_off, color: Colors.white, size: 18))),
            const Spacer(),
            GestureDetector(onTap: () => setState(() => isFollowing = !isFollowing), child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: isFollowing ? Colors.grey : Colors.red, borderRadius: BorderRadius.circular(20)), child: Text(isFollowing ? "Following" : "+ Follow", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
          ])),
          const SizedBox(height: 18),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [seatWidget(0), seatWidget(1), seatWidget(2), seatWidget(3)]),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [seatWidget(4), seatWidget(5), seatWidget(6), seatWidget(7)]),
          ])),
          const SizedBox(height: 18),
          Expanded(child: Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.black.withOpacity(0.35), borderRadius: const BorderRadius.vertical(top: Radius.circular(20))), child: Column(children: const [Row(children: [CircleAvatar(backgroundColor: Colors.purple, child: Text("A", style: TextStyle(color: Colors.white))), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Ayesha", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Hello everyone", style: TextStyle(color: Colors.white70))]))]), SizedBox(height: 14), Row(children: [CircleAvatar(backgroundColor: Colors.pink, child: Text("B", style: TextStyle(color: Colors.white))), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Bilal", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Nice room", style: TextStyle(color: Colors.white70))]))])]))),
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10), color: Colors.black.withOpacity(0.35), child: Row(children: [Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)), child: const Text("Chat ...", style: TextStyle(color: Colors.white70)))), const SizedBox(width: 8), _bottomIcon(Icons.send, Colors.purple), const SizedBox(width: 8), _bottomIcon(Icons.mic, Colors.blue), const SizedBox(width: 8), _bottomIcon(Icons.card_giftcard, Colors.red), const SizedBox(width: 8), _bottomIcon(Icons.sports_kabaddi, Colors.orange, label: "PK"), const SizedBox(width: 8), _bottomIcon(Icons.emoji_emotions, Colors.amber)])),
        ])),
      ),
    );
  }

  Widget _bottomIcon(IconData icon, Color color, {String? label}) {
    return Container(width: 48, height: 48, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)), child: Center(child: label != null ? const Text("PK", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)) : Icon(icon, color: Colors.white)));
  }
}