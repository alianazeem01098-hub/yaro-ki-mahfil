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
  Color bgColor = const Color(0xFF2A4A4A);
  String roomTime = "PK 02:45";
  int seatCount = 7;
  String selectedDownload = "love kush";
  bool isMusicOn = false;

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
    final profPath = prefs.getString('my_profile_dp');
    final savedName = prefs.getString('room_name');
    if (dpPath != null && File(dpPath).existsSync()) {
      setState(() => hostDp = File(dpPath));
    }
    if (bgPath != null && File(bgPath).existsSync()) {
      setState(() => bgImage = File(bgPath));
    }
    if (profPath != null && File(profPath).existsSync()) {
      setState(() => profileDp = File(profPath));
    }
    if (savedName != null) {
      setState(() {
        roomName = savedName;
        nameCtrl.text = savedName;
      });
    }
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
      setState(() => seats[index] = "love kush");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Seat pe baith gaye")));
    } else {
      showDialog(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text("Seat se uthna hai?"),
          content: Text("${seats[index]} Seat se uth jaye?"),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Nahi")),
            ElevatedButton(
              onPressed: () {
                setState(() => seats[index] = null);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Seat se uth gaye")));
              },
              child: const Text("Haan, Utho"),
            ),
          ],
        ),
      );
    }
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) {
        return DraggableScrollableSheet(
          initialChildSize: 0.9,
          expand: false,
          builder: (ctx, ctrl) {
            return SingleChildScrollView(
              controller: ctrl,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Room Settings", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("Room ka Naam", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(hintText: "Mahfil Room", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('room_name', nameCtrl.text);
                        setState(() => roomName = nameCtrl.text);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Naam Save ho gaya")));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                      child: const Text("Naam Save Karo", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text("Host DP", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: pickHostDp,
                        child: Container(
                          width: 66,
                          height: 66,
                          decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.purple),
                          child: hostDp != null ? ClipOval(child: Image.file(hostDp!, fit: BoxFit.cover, width: 66, height: 66)) : const Icon(Icons.person, color: Colors.white, size: 30),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(onPressed: pickHostDp, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text("DP Badlo", style: TextStyle(color: Colors.white))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("Room Background", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: pickBg,
                        child: Container(width: 66, height: 66, decoration: BoxDecoration(color: Colors.teal, borderRadius: BorderRadius.circular(12)), child: bgImage != null ? ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(bgImage!, fit: BoxFit.cover)) : const Icon(Icons.image, color: Colors.white)),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(onPressed: pickBg, style: ElevatedButton.styleFrom(backgroundColor: Colors.teal), child: const Text("Background Badlo", style: TextStyle(color: Colors.white))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("Seat Kam / Zyada", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      IconButton(onPressed: () { if (seatCount > 1) setState(() => seatCount--); }, icon: const Icon(Icons.remove_circle, color: Colors.purple)),
                      Text("$seatCount Seats", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(onPressed: () { if (seatCount < 8) setState(() => seatCount++); }, icon: const Icon(Icons.add_circle, color: Colors.purple)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text("Download Kiya Hua - Mere Room Me Aayega", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: ["Golden Frame", "Party Lights", "Neon", "VIP Frame", "Crown"].map((e) {
                      return GestureDetector(
                        onTap: () => setState(() => selectedDownload = e),
                        child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: BoxDecoration(color: selectedDownload == e ? Colors.purple : Colors.white, border: Border.all(color: Colors.purple), borderRadius: BorderRadius.circular(20)), child: Text(e, style: TextStyle(color: selectedDownload == e ? Colors.white : Colors.purple))),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text("Member List", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ListTile(leading: const CircleAvatar(backgroundColor: Colors.purple, child: Icon(Icons.shield, color: Colors.white)), title: const Text("love kush (Host)", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: const Text("love kush ko Admin banao")),
                  ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: const Text("Ayesha"), subtitle: const Text("Admin Dena")),
                  ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: const Text("Bilal"), subtitle: const Text("Admin Dena")),
                  ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: const Text("Noor"), subtitle: const Text("Admin Dena")),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _seatWidget(int index) {
    bool isOccupied = seats[index] != null;
    String? name = seats[index];
    return GestureDetector(
      onTap: () => onSeatTap(index),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: index == 0 ? Colors.yellow : Colors.white, width: 2),
              gradient: isOccupied ? null : const LinearGradient(colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)]),
              color: isOccupied ? Colors.white : null,
              image: isOccupied ? const DecorationImage(image: AssetImage("assets/dp.png"), fit: BoxFit.cover) : null,
            ),
            child: isOccupied ? const Icon(Icons.person, color: Colors.purple, size: 30) : const Icon(Icons.add, color: Colors.orange, size: 34),
          ),
          const SizedBox(height: 6),
          Text(isOccupied ? name! : "Khali", style: const TextStyle(color: Colors.white, fontSize: 13)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: bgImage != null ? DecorationImage(image: FileImage(bgImage!), fit: BoxFit.cover) : null,
          gradient: bgImage == null ? LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [bgColor, const Color(0xFF1A2A2A)]) : null,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back, color: Colors.white)),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: pickHostDp,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                        child: hostDp != null ? ClipOval(child: Image.file(hostDp!, fit: BoxFit.cover)) : const Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(roomName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("ID: 7767 • Live • $roomTime", style: const TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: openSettings,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                        child: const Icon(Icons.settings, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => setState(() => isFollowing = !isFollowing),
                      child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: isFollowing ? Colors.grey : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(isFollowing ? "Following" : "+ Follow", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 18, crossAxisSpacing: 10),
                    itemCount: seatCount,
                    itemBuilder: (_, i) => _seatWidget(i),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(backgroundColor: Colors.pink, child: Text("A", style: TextStyle(color: Colors.white))),
                        const SizedBox(width: 10),
                        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Ayesha: Hello everyone", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Welcome to my room", style: TextStyle(color: Colors.white70))])),
                        GestureDetector(onTap: () => setState(() => isMusicOn = !isMusicOn), child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle), child: Icon(isMusicOn ? Icons.music_note : Icons.music_off, color: Colors.white))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)), child: const Text("Chat...", style: TextStyle(color: Colors.grey)))),
                        const SizedBox(width: 8),
                        _bottomIcon(Icons.send, Colors.purple),
                        const SizedBox(width: 8),
                        _bottomIcon(Icons.mic, Colors.blue),
                        const SizedBox(width: 8),
                        _bottomIcon(Icons.card_giftcard, Colors.red),
                        const SizedBox(width: 8),
                        _bottomIcon(Icons.sports_kabaddi, Colors.orange, label: "PK"),
                        const SizedBox(width: 8),
                        _bottomIcon(Icons.emoji_emotions, Colors.amber),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomIcon(IconData icon, Color color, {String? label}) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Center(child: label != null ? Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)) : Icon(icon, color: Colors.white)),
    );
  }
}