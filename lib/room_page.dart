import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RoomPage extends StatefulWidget {
  final String? title;
  const RoomPage({super.key, this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  File? hostDp;
  File? bgImage;
  final ImagePicker _picker = ImagePicker();
  bool isFollowing = false;

  Future<void> pickHostDp() async {
    final XFile? p = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (p != null) setState(() => hostDp = File(p.path));
  }

  Future<void> pickBg() async {
    final XFile? p = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (p != null) setState(() => bgImage = File(p.path));
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2A0A4A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text("Settings", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ListTile(leading: const Icon(Icons.account_circle, color: Colors.amber), title: const Text("Host DP - Gallery", style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(context); pickHostDp(); }),
          ListTile(leading: const Icon(Icons.wallpaper, color: Colors.green), title: const Text("Background - Gallery", style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(context); pickBg(); }),
        ]),
      ),
    );
  }

  Widget seat(String name, bool isHost) {
    return Column(children: [
      GestureDetector(
        onTap: isHost ? pickHostDp : null,
        child: Container(
          width: 72, height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: isHost ? Colors.yellow : Colors.orange, width: 3),
            gradient: isHost ? null : const LinearGradient(colors: [Color(0xFFFF6B9D), Color(0xFFFFA726)]),
            image: isHost && hostDp != null ? DecorationImage(image: FileImage(hostDp!), fit: BoxFit.cover) : null,
            color: isHost && hostDp == null ? Colors.amber : null,
          ),
          child: isHost
              ? (hostDp == null ? const Icon(Icons.person, color: Colors.white, size: 34) : null)
              : const Icon(Icons.add, color: Colors.white, size: 34),
        ),
      ),
      const SizedBox(height: 6),
      Text(name, style: const TextStyle(color: Colors.white, fontSize: 13)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: bgImage != null ? DecorationImage(image: FileImage(bgImage!), fit: BoxFit.cover) : null,
          gradient: bgImage == null ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF2A0A4A), Color(0xFF4A0E6E)]) : null,
        ),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(children: [
                const Icon(Icons.arrow_back, color: Colors.white),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: pickHostDp,
                  child: Container(
                    width: 46, height: 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white,
                      border: Border.all(color: Colors.white, width: 2),
                      image: hostDp != null ? DecorationImage(image: FileImage(hostDp!), fit: BoxFit.cover) : null,
                    ),
                    child: hostDp == null ? const Icon(Icons.person, color: Colors.purple) : null,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(widget.title ?? "Mahfil Room", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const Text("ID: 7700001", style: TextStyle(color: Colors.white70, fontSize: 12)),
                ])),
                GestureDetector(
                  onTap: openSettings,
                  child: Container(padding: const EdgeInsets.all(6), decoration: const BoxDecoration(color: Color(0xFF00E676), shape: BoxShape.circle), child: const Icon(Icons.check, color: Colors.black, size: 20)),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(children: [
                const Text("Top Gifter:", style: TextStyle(color: Colors.white70)),
                const SizedBox(width: 6),
                Row(children: ["A", "S", "N"].map((e) => Container(margin: const EdgeInsets.only(right: 4), width: 28, height: 28, decoration: const BoxDecoration(color: Colors.amber, shape: BoxShape.circle), child: Center(child: Text(e, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))).toList()),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => isFollowing = !isFollowing),
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: isFollowing ? Colors.grey : Colors.red, borderRadius: BorderRadius.circular(20)), child: Text(isFollowing ? "Following" : "+ Follow", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                ),
              ]),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
              child: Row(children: const [
                Icon(Icons.download, color: Colors.amber, size: 20),
                SizedBox(width: 8),
                Text("My Downloads:", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                SizedBox(width: 6),
                Expanded(child: Text("Golden Frame  •  Party Li...", style: TextStyle(color: Colors.white70), overflow: TextOverflow.ellipsis)),
                Text("Add +", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
              ]),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [seat("love kush", true), seat("Khali Seat", false), seat("Khali Seat", false), seat("Khali Seat", false)]),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [seat("Khali Seat", false), seat("Khali Seat", false), seat("Khali Seat", false), seat("Khali Seat", false)]),
              ]),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(color: Color(0xFF2A0A4A), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                child: Column(children: const [
                  Row(children: [CircleAvatar(backgroundColor: Colors.purple, child: Text("A", style: TextStyle(color: Colors.white))), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Ayesha", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Hello everyone", style: TextStyle(color: Colors.white70))]))]),
                  SizedBox(height: 14),
                  Row(children: [CircleAvatar(backgroundColor: Colors.pink, child: Text("B", style: TextStyle(color: Colors.white))), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Bilal", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Nice room", style: TextStyle(color: Colors.white70))]))]),
                ]),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              color: const Color(0xFF2A0A4A),
              child: Row(children: [
                Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)), child: const Text("Chat ...", style: TextStyle(color: Colors.white70)))),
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
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _bottomIcon(IconData icon, Color color, {String? label}) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
      child: Center(child: label != null ? const Text("PK", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)) : Icon(icon, color: Colors.white)),
    );
  }
}