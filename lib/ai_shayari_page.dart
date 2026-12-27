import 'dart:math';
import 'package:flutter/material.dart';

class AIShayariPage extends StatefulWidget {
  const AIShayariPage({super.key});
  @override
  State<AIShayariPage> createState() => _AIShayariPageState();
}

class _AIShayariPageState extends State<AIShayariPage> {
  String shayari = "Button dabao, Yaro AI tumhare liye nayi Shayari banayegi ✨";
  List<String> list = [
    "Yaro ki mahfil me aaye ho,\nDil se dil milaye ho,\nTumhare aane se mahfil me,\nChaandni si chha gayi hai! 🌙",
    "Dosti me doori to aati rehti hai,\nPhir bhi sacchi dosti dil me rehti hai,\nYaro ki mahfil me jo ek baar aaya,\nUski yaad hamesha rehti hai! ❤️",
    "Raato ko neend nahi aati,\nYaro ki yaad satati hai,\nMahfil me jab sab milte hai,\nTab dil ko khushi milti hai! 🔥",
    "Zindagi me khushi chahiye to,\nYaro ka saath chahiye,\nMahfil me baith ke jo has de,\nUsse bada sukh kya chahiye! 😎",
    "Chai peene ka bahana chahiye,\nYaro se milne ka tarana chahiye,\nMahfil me sab apne hai,\nBas dil se dil milana chahiye! ☕✨",
    "Jab tak Yaro ka saath hai,\nHar mushkil me bhi aas hai,\nMahfil me jo ek baar aaya,\nWo apna hi khaas hai! 👑",
  ];

  void gen() {
    setState(() {
      shayari = list[Random().nextInt(list.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("AI Shayari ✨", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20)),
              child: Text(shayari, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.6)),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: gen,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(30)),
                child: const Text("Nayi Shayari Banao ✨", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}