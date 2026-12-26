import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RoomPage extends StatefulWidget {
  final String title;
  const RoomPage({super.key, required this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  bool micOn = false;
  String hostDp = "";
  String bgDp = "";
  String selectedFrame = "Normal";
  List<String> frames = ["Normal", "Golden Frame", "Party Lights", "VIP Frame", "Crown"];
  List<Map<String, dynamic>> seats = List.generate(8, (i) => {"name": i == 0 ? "Host - love kush" : "Khali Seat ${i + 1}", "taken": i == 0, "mic": i == 0});
  List<String> chats = ["Ayesha: Hi yaar!", "Bilal: Kya haal hai?", "Noor: Song sunao"];

  Future<void> _pickImage(bool isHost) async {
    final picker = ImagePicker();
    final img = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    setState(() { if (isHost) hostDp = img.path; else bgDp = img.path; });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(isHost ? "Host DP lag gayi" : "Background DP lag gayi")));
  }

  void _openSettings() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Room Settings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(leading: const Icon(Icons.person), title: const Text("Host DP Change"), onTap: () { Navigator.pop(context); _pickImage(true); }),
            ListTile(leading: const Icon(Icons.image), title: const Text("Background DP Change"), onTap: () { Navigator.pop(context); _pickImage(false); }),
            const Text("Frame Chuno", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: frames.map((f) => ChoiceChip(label: Text(f), selected: selectedFrame == f, onSelected: (_) => setState(() { selectedFrame = f; Navigator.pop(context); }))).toList()),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _openChat() {
    final c = TextEditingController();
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (ctx) => Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom), child: Container(height: 420, padding: const EdgeInsets.all(16), child: Column(children: [const Text("Room Chat", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Expanded(child: ListView.builder(itemCount: chats.length, itemBuilder: (_, i) => ListTile(leading: const CircleAvatar(child: Icon(Icons.person, size: 16)), title: Text(chats[i])))), Row(children: [Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: "Message likho..."))), IconButton(icon: const Icon(Icons.send, color: Colors.purple), onPressed: () { if (c.text.isNotEmpty) setState(() => chats.add("Me: