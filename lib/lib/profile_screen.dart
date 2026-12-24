import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "love kush";
  String myId = "20007";
  String dp = "https://i.pravatar.cc/300?img=12";
  List<String> dps = [
    "https://i.pravatar.cc/300?img=12",
    "https://i.pravatar.cc/300?img=32",
    "https://i.pravatar.cc/300?img=47",
    "https://i.pravatar.cc/300?img=5",
    "https://i.pravatar.cc/300?img=8",
    "https://i.pravatar.cc/300?img=15",
    "https://i.pravatar.cc/300?img=22",
    "https://i.pravatar.cc/300?img=68",
  ];

  void pickDP() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("DP Chuno"),
        content: SizedBox(
          width: 300,
          height: 200,
          child: GridView.count(
            crossAxisCount: 4,
            children: dps.map((u) {
              return GestureDetector(
                onTap: () {
                  setState(() => dp = u);
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: ClipOval(child: Image.network(u, fit: BoxFit.cover)),
                ),
              );
            }).toList(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Band")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2A0A4A), Color(0xFF12001F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: pickDP,
                  child: ClipOval(child: Image.network(dp, width: 130, height: 130, fit: BoxFit.cover)),
                ),
                const SizedBox(height: 10),
                Text(name, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                Text("ID $myId", style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(20)),
                      child: const Text("Lv 1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(20)),
                      child: const Text("VIP", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text("DP dabao, badal jayegi", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}