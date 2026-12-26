import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});
  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  String familyDp1 = "";
  String familyDp2 = "";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    familyDp1 = p.getString("family_dp_1") ?? "";
    familyDp2 = p.getString("family_dp_2") ?? "";
    if (mounted) setState(() {});
  }

  Future<void> _pickDp(int which) async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    final p = await SharedPreferences.getInstance();
    if (which == 1) { setState(() => familyDp1 = img.path); await p.setString("family_dp_1", img.path); } else { setState(() => familyDp2 = img.path); await p.setString("family_dp_2", img.path); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: const Text("Royal Family", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _familyCard("Yaro Ki Mahfil", "12 Members", familyDp1, () => _pickDp(1)),
          const SizedBox(height: 12),
          _familyCard("Dost Family", "8 Members", familyDp2, () => _pickDp(2)),
          const SizedBox(height: 16),
          const Text("Family DP badalne ke liye DP pe click karo, Gallery se lagegi", style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _familyCard(String name, String members, String dp, VoidCallback onTap) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(name: name, dp: dp))),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFFFD700))),
        child: Row(children: [
          GestureDetector(onTap: onTap, child: CircleAvatar(radius: 30, backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null, backgroundColor: Colors.white, child: dp.isEmpty ? const Icon(Icons.groups, color: Colors.purple) : null)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)), Text(members, style: const TextStyle(color: Colors.white70))])),
          const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
        ]),
      ),
    );
  }
}

class FamilyDetailPage extends StatelessWidget {
  final String name;
  final String dp;
  const FamilyDetailPage({super.key, required this.name, required this.dp});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: Text(name, style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: CircleAvatar(radius: 50, backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null, backgroundColor: Colors.white, child: dp.isEmpty ? const Icon(Icons.groups, size: 40, color: Colors.purple) : null)),
          const SizedBox(height: 12),
          Center(child: Text(name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))),
          const SizedBox(height: 20),
          const Text("Members", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const ListTile(tileColor: Color(0xFF2A1650), title: Text("Ayesha", style: TextStyle(color: Colors.white)), leading: CircleAvatar(child: Icon(Icons.person))),
          const SizedBox(height: 8),
          const ListTile(tileColor: Color(0xFF2A1650), title: Text("Bilal", style: TextStyle(color: Colors.white)), leading: CircleAvatar(child: Icon(Icons.person))),
          const SizedBox(height: 8),
          const ListTile(tileColor: Color(0xFF2A1650), title: Text("Noor", style: TextStyle(color: Colors.white)), leading: CircleAvatar(child: Icon(Icons.person))),
        ]),
      ),
    );
  }
}