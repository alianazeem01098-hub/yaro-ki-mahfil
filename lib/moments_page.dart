import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  final List<Map<String, String>> moments = [
    {"text": "Aaj ki mahfil mast thi", "img": ""},
    {"text": "Family ke saath maza aaya", "img": ""},
  ];

  Future<void> _addMoment() async {
    final c = TextEditingController();
    String imgPath = "";
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(builder: (ctx, setD) => AlertDialog(
        title: const Text("Naya Moment"),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: c, decoration: const InputDecoration(hintText: "Kuch likho")),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () async { final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80); if (img != null) setD(() => imgPath = img.path); }, child: const Text("Gallery se Photo lagao")),
          if (imgPath.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Image.file(File(imgPath), height: 80)),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(onPressed: () { if (c.text.isNotEmpty) setState(() => moments.insert(0, {"text": c.text, "img": imgPath})); Navigator.pop(context); }, child: const Text("Post")),
        ],
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: const Text("Moments", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: moments.length,
        itemBuilder: (_, i) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white24)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 10), Text("love kush", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            Text(moments[i]["text"]!, style: const TextStyle(color: Colors.white)),
            if (moments[i]["img"]!.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 10), child: ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(moments[i]["img"]!), height: 180, width: double.infinity, fit: BoxFit.cover))),
            const SizedBox(height: 10),
            const Row(children: [Icon(Icons.favorite, color: Colors.red, size: 20), SizedBox(width: 6), Text("12", style: TextStyle(color: Colors.white)), SizedBox(width: 16), Icon(Icons.comment, size: 20, color: Colors.white), SizedBox(width: 6), Text("3", style: TextStyle(color: Colors.white))]),
          ]),
        ),
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: const Color(0xFFFFD700), onPressed: _addMoment, child: const Icon(Icons.add, color: Colors.black)),
    );
  }
}