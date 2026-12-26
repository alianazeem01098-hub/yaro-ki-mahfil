import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MePage extends StatefulWidget {
  const MePage({super.key});
  @override
  State<MePage> createState() => _MePageState();
}

class _MePageState extends State<MePage> {
  String myName = "Love Kush";
  String myId = "7767";
  String myDp = "";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      myName = p.getString('my_profile_name') ?? "Love Kush";
      myId = p.getString('my_profile_id') ?? "7767";
      myDp = p.getString('my_profile_dp') ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        title: const Text("Profile", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 26)),
        centerTitle: true,
        actions: const [Icon(Icons.settings, color: Colors.black, size: 30), SizedBox(width: 12), Icon(Icons.upload, color: Colors.black, size: 30), SizedBox(width: 12)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Profile Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)]),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(radius: 34, backgroundColor: Colors.purple, backgroundImage: myDp.isNotEmpty ? FileImage(File(myDp)) : null, child: myDp.isEmpty ? const Icon(Icons.person, color: Colors.white, size: 35) : null),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(myName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                          Text("ID: $myId", style: const TextStyle(color: Colors.grey, fontSize: 14)),
                          const SizedBox(height: 4),
                          const Row(children: [Icon(Icons.location_on, size: 14, color: Colors.grey), Text(" India", style: TextStyle(color: Colors.grey, fontSize: 13))]),
                        ]),
                      ),
                      const Icon(Icons.verified, color: Colors.blue, size: 24),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: const Text("Edit Profile - Naam / DP Badlo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Diamonds + Coins
            Row(children: [
              Expanded(child: _moneyCard("💎", "Diamonds", "1250", const Color(0xFFEAF4FF))),
              const SizedBox(width: 12),
              Expanded(child: _moneyCard("🪙", "Coins", "850", const Color(0xFFFFF8E1))),
            ]),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Profile Pictures", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)), Text("See All >", style: TextStyle(color: Colors.purple.shade400, fontSize: 16))]),
            const Text("Jo Follow karega, uski DP yaha aayegi", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _friend("A", "Ayesha"),
              _friend("B", "Bilal"),
              _friend("N", "Noor"),
              _friend("S", "Sona"),
              _friend("R", "Rahul"),
            ]),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("▦ My Grid", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)), Text("Edit >", style: TextStyle(color: Colors.purple.shade400, fontSize: 16))]),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _grid(Icons.image, "Photos"),
                _grid(Icons.favorite_border, "Liked"),
                _grid(Icons.star_border, "Favorites"),
                _grid(Icons.card_giftcard, "Gifts"),
                _grid(Icons.videocam_outlined, "Videos"),
                _grid(Icons.bookmark_border, "Saved"),
                _grid(Icons.emoji_emotions_outlined, "Moments"),
                _grid(Icons.lock_outline, "Private"),
              ],
            ),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: Container(height: 100, decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), image: myDp.isNotEmpty ? DecorationImage(image: FileImage(File(myDp)), fit: BoxFit.cover) : null, color: Colors.purple.shade100), child: myDp.isEmpty ? const Center(child: Icon(Icons.person, size: 40, color: Colors.purple)) : null)),
              const SizedBox(width: 10),
              Expanded(child: _addBox()),
              const SizedBox(width: 10),
              Expanded(child: _addBox()),
              const SizedBox(width: 10),
              Expanded(child: _addBox()),
            ]),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _moneyCard(String emoji, String label, String value, Color bg) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 32)),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: Colors.grey, fontSize: 15)), Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24))]),
      ]),
    );
  }

  Widget _friend(String letter, String name) {
    return Column(children: [
      CircleAvatar(radius: 28, backgroundColor: Colors.purple, child: Text(letter, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22))),
      const SizedBox(height: 4),
      Text(name, style: const TextStyle(fontSize: 12)),
    ]);
  }

  Widget _grid(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(12)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.purple, size: 26), const SizedBox(height: 4), Text(label, style: const TextStyle(fontSize: 12))]),
    );
  }

  Widget _addBox() {
    return Container(
      height: 100,
      decoration: BoxDecoration(border: Border.all(color: Colors.purple.shade200), borderRadius: BorderRadius.circular(12)),
      child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add, color: Colors.purple, size: 30), Text("Add")]),
    );
  }
}