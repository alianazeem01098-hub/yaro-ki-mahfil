import 'package:flutter/material.dart';
import 'ai_shayari_page.dart';
import 'ai_guard.dart';

class AIPage extends StatefulWidget {
  const AIPage({super.key});
  @override
  State<AIPage> createState() => _AIPageState();
}

class _AIPageState extends State<AIPage> {
  TextEditingController msgC = TextEditingController();
  List<Map<String, String>> chats = [
    {"who": "ai", "msg": "Hello Yaro! 👋 Main Yaro AI hu. Kuch bhi pucho — Shayari, Joke, Room ka idea, ya bas baat karo."},
  ];

  String getReply(String q) {
    q = q.toLowerCase();
    if (q.contains("shayari")) {
      return "Yaro ki mahfil me aaye ho,\nDil se dil milaye ho,\nTumhare aane se mahfil me,\nChaandni si chha gayi hai! 🌙✨";
    }
    if (q.contains("joke")) {
      return "Ek Yaro dusre se bola — Bhai Room me kyu aaya?\nDusra bola — Yahan sab apne hai, isliye dil lag jata hai! 😂🔥";
    }
    if (q.contains("room")) {
      return "Room banane ke liye Home pe + Room Banao dabao, Naam likho, DP chuno, aur Room Banao dabao. Bas! 🎤";
    }
    if (q.contains("mood") || q.contains("sad") || q.contains("udaas")) {
      return "Arre Yaro, udaas mat ho. Yahan sab apne hai. Room me jao, dosto se baat karo — dil halka ho jayega ❤️";
    }
    if (q.contains("hello") || q.contains("hi") || q.contains("hey")) {
      return "Hello Yaro! Kaise ho? Aaj Mahfil me kya chal raha hai? 😎";
    }
    return "Wah Yaro, acchi baat boli! 😎 Thoda aur batao — main sun raha hu. Shayari chahiye to 'Shayari suna' likho.";
  }

  void send() {
    if (msgC.text.trim().isEmpty) return;
    String q = msgC.text.trim();

    // GUARD WALI AI - YAHAN JUDI HAI
    if (AIGuard.isBad(q)) {
      setState(() {
        chats.add({"who": "me", "msg": AIGuard.clean(q)});
        chats.add({"who": "ai", "msg": AIGuard.warning()});
      });
      msgC.clear();
      return;
    }

    setState(() {
      chats.add({"who": "me", "msg": q});
      chats.add({"who": "ai", "msg": getReply(q)});
    });
    msgC.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Row(
          children: [
            CircleAvatar(backgroundColor: Color(0xFFFFD700), child: Text("🤖", style: TextStyle(fontSize: 20))),
            SizedBox(width: 10),
            Text("Yaro AI", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: Color(0xFFFFD700)),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (c) => const AIShayariPage()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (c) => const AIShayariPage()));
            },
            child: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(14)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("✨ AI Shayari Banao — Yahan Dabao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: chats.length,
              itemBuilder: (c, i) {
                bool isMe = chats[i]["who"] == "me";
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: isMe ? const Color(0xFFFFD700) : Colors.white10,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(chats[i]["msg"]!, style: TextStyle(color: isMe ? Colors.black : Colors.white, fontSize: 14)),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: msgC,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Yaro AI se kuch pucho...",
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: send,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                    child: const Icon(Icons.send, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}