import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class MePage extends StatefulWidget {
  const MePage({super.key});
  @override
  State<MePage> createState() => _MePageState();
}

class _MePageState extends State<MePage> {
  String name = "Love Kush";
  String id = "7767";
  String dp = "";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      name = p.getString('my_profile_name') ?? "Love Kush";
      id = p.getString('my_profile_id') ?? "7767";
      dp = p.getString('my_profile_dp') ?? "";
    });
  }

  Future<void> _logout() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('is_logged_in', false);
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginPage(onDone: () {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text("Dobara Login ho gaya")))), (r) => false);
      })),
      (r) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null,
            child: dp.isEmpty ? const Icon(Icons.person, size: 55, color: Colors.purple) : null,
          ),
          const SizedBox(height: 12),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
            child: Text("ID: $id", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20),
          _tile(Icons.person, "Meri Profile", "Naam, ID, DP"),
          _tile(Icons.wallet, "Mera Wallet", "Coins, Gifts"),
          _tile(Icons.history, "Meri History", "Rooms, Chats"),
          _tile(Icons.settings, "Settings", "App Settings"),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Text("Logout", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String t, String s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: Colors.purple.shade100, child: Icon(icon, color: Colors.purple)),
        title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(s),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}