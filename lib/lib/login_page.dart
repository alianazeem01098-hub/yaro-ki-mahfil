import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onDone;
  const LoginPage({super.key, required this.onDone});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nameCtrl = TextEditingController(text: "Love Kush");
  final idCtrl = TextEditingController(text: "7767");
  String dpPath = "";
  bool isLoading = false;

  Future<void> _pickDp() async {
    final picker = ImagePicker();
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() => dpPath = img.path);
    }
  }

  void _generateId() {
    final now = DateTime.now().millisecondsSinceEpoch % 9000 + 1000;
    idCtrl.text = now.toString();
    setState(() {});
  }

  Future<void> _saveAndGo() async {
    if (nameCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Pehle Apna Naam likho")));
      return;
    }
    if (idCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Pehle ID banao")));
      return;
    }
    setState(() => isLoading = true);
    final p = await SharedPreferences.getInstance();
    await p.setString('my_profile_name', nameCtrl.text);
    await p.setString('my_profile_id', idCtrl.text);
    await p.setString('my_profile_dp', dpPath);
    await p.setBool('is_logged_in', true);
    setState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Welcome ${nameCtrl.text}! ID ${idCtrl.text} ban gayi")));
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A0A4A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(child: Text("🎉", style: TextStyle(fontSize: 60))),
              const Center(child: Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold))),
              const Center(child: Text("Apni ID banao, sabse baat karo", style: TextStyle(color: Colors.white70, fontSize: 15))),
              const SizedBox(height: 30),
              Center(
                child: GestureDetector(
                  onTap: _pickDp,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.white,
                        backgroundImage: dpPath.isNotEmpty ? FileImage(File(dpPath)) : null,
                        child: dpPath.isEmpty ? const Icon(Icons.person, color: Colors.purple, size: 50) : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle), child: const Icon(Icons.camera_alt, color: Colors.white, size: 18)),
                      ),
                    ],
                  ),
                ),
              ),
              const Center(child: Padding(padding: EdgeInsets.only(top: 8), child: Text("DP lagane ke liye Photo pe tap karo", style: TextStyle(color: Colors.white70)))),
              const SizedBox(height: 24),
              const Text("Apna Naam", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: nameCtrl,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(hintText: "Jaise - Love Kush", fillColor: Colors.white, filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
              ),
              const SizedBox(height: 16),
              const Text("Apni ID", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: idCtrl,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(hintText: "Jaise - 7767", fillColor: Colors.white, filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(onPressed: _generateId, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16)), child: const Text("ID Banao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _saveAndGo,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("Shuru Karo - Mahfil me Jao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
                ),
              ),
              const SizedBox(height: 14),
              const Center(child: Text("Ye ID har jagah dikhegi - Room me, Chat me, Moments me", textAlign: TextAlign.center, style: TextStyle(color: Colors.white70))),
            ],
          ),
        ),
      ),
    );
  }
}