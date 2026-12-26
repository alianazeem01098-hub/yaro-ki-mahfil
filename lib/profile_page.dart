import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "love kush";
  String myDp = "";
  int coins = 15000;

  final followers = ["Ayesha", "Bilal", "Noor", "Sona"];
  final myPhotos = ["Photo 1", "Photo 2", "Photo 3", "Photo 4", "Photo 5", "Photo 6"];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    myDp = p.getString("my_profile_dp") ?? "";
    coins = p.getInt("coins") ?? 15000;
    name = p.getString("my_name") ?? "love kush";
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("my_profile_dp", myDp);
    await p.setString("my_name", name);
    await p.setInt("coins", coins);
  }

  Future<void> _pickDp() async {
    final picker = ImagePicker();
    final img = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    setState(() => myDp = img.path);
    await _save();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("DP lag gayi")));
  }

  void _editName() {
    final c = TextEditingController(text: name);
    showDialog(context: context, builder: (_) => AlertDialog(title: const Text("Naam Badlo"), content: TextField(controller: c), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")), ElevatedButton(onPressed: () async { if (c.text.isNotEmpty) setState(() => name = c.text); await _save(); Navigator.pop(context); }, child: const Text("Save"))]));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Me", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: [IconButton(onPressed: _editName, icon: const Icon(Icons.edit, color: Colors.white))]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                GestureDetector(onTap: _pickDp, child: Stack(children: [CircleAvatar(radius: 36, backgroundImage: myDp.isNotEmpty ? FileImage(File(myDp)) : null, backgroundColor: Colors.white, child: myDp.isEmpty ? const Icon(Icons.person, size: 40, color: Colors.purple) : null), const Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 11, backgroundColor: Colors.orange, child: Icon(Icons.edit, size: 12, color: Colors.white)))])),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Text(name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(width: 6), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(10)), child: const Text("VIP", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))]), const Text("ID: 2000 • Level 5", style: TextStyle(color: Colors.white70)), const SizedBox(height: 4), Text("Coins: $coins", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text("Followers", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          SizedBox(height: 80, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: followers.length, itemBuilder: (_, i) => Container(margin: const EdgeInsets.only(right: 12), child: Column(children: [const CircleAvatar(radius: 26, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white)), Text(followers[i])])))),
          const SizedBox(height: 16),
          const Text("My Grid Photos", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8), itemCount: myPhotos.length, itemBuilder: (_, i) => Container(decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.image, color: Colors.purple), Text(myPhotos[i], style: const TextStyle(fontSize: 12))])))),
          const SizedBox(height: 16),
          ListTile(tileColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.monetization_on, color: Colors.orange), title: const Text("Mere Coins"), trailing: Text("$coins", style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(height: 10),
          ListTile(tileColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.settings, color: Colors.purple), title: const Text("Settings")),
          const SizedBox(height: 10),
          ListTile(tileColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.logout, color: Colors.red), title: const Text("Logout")),
        ],
      ),
    );
  }
}