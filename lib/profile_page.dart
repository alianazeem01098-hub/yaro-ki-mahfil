import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'user_data.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String profileDp = "";
  String myName = "love kush";
  String myId = "";
  String myCoins = "100";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    profileDp = p.getString("my_profile_dp") ?? "";
    myName = p.getString("my_profile_name") ?? "love kush";
    myId = p.getString("my_profile_id") ?? "";
    if (myId.isEmpty) {
      myId = "YARO${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}";
      await p.setString("my_profile_id", myId);
    }
    myCoins = p.getString("my_coins") ?? "100";

    // YE 2 LINE HI ASLI FIX HAI - Profile wali DP ko sab jagah wali bana diya
    if (profileDp.isNotEmpty) {
      UserData.dpFile.value = File(profileDp);
    }
    UserData.name.value = myName;

    if (mounted) setState(() {});
  }

  Future<void> _pickDp() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    final p = await SharedPreferences.getInstance();
    setState(() => profileDp = img.path);
    await p.setString("my_profile_dp", img.path);
    // Yahan se DP Room / Chat - har jagah badlegi
    UserData.setDP(File(img.path));
  }

  Future<void> _editName() async {
    final c = TextEditingController(text: myName);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Naam Badlo"),
        content: TextField(controller: c),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              final p = await SharedPreferences.getInstance();
              setState(() => myName = c.text);
              await p.setString("my_profile_name", c.text);
              UserData.setName(c.text);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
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
        title: const Text("VIP Profile", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          GestureDetector(
            onTap: _pickDp,
            child: UserDP(size: 110), // Ab ye DP har jagah wali hai
          ),
          const SizedBox(height: 6),
          const Text("DP badalne ke liye DP pe click karo - Gallery se lagegi", style: TextStyle(color: Colors.white70, fontSize: 11)),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(myName, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            IconButton(onPressed: _editName, icon: const Icon(Icons.edit, color: Color(0xFFFFD700), size: 20)),
          ]),
          Text("ID: $myId", style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFFFD700))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              Column(children: [Text(myCoins, style: const TextStyle(color: Color(0xFFFFD700), fontSize: 20, fontWeight: FontWeight.bold)), const Text("Coins", style: TextStyle(color: Colors.white70))]),
              const Column(children: [Text("0", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text("Followers", style: TextStyle(color: Colors.white70))]),
              const Column(children: [Text("VIP 1", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text("Level", style: TextStyle(color: Colors.white70))]),
            ]),
          ),
          const SizedBox(height: 16),
          const ListTile(tileColor: Color(0xFF2A1650), leading: Icon(Icons.settings, color: Colors.white), title: Text("Settings", style: TextStyle(color: Colors.white))),
          const SizedBox(height: 8),
          const ListTile(tileColor: Color(0xFF2A1650), leading: Icon(Icons.help, color: Colors.white), title: Text("Help", style: TextStyle(color: Colors.white))),
        ]),
      ),
    );
  }
}