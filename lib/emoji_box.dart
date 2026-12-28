import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmojiBox extends StatelessWidget {
  final Function(String) onPick;
  const EmojiBox({super.key, required this.onPick});

  String noto(String code) {
    return "https://fonts.gstatic.com/s/e/notoemoji/latest/$code/lottie.json";
  }

  @override
  Widget build(BuildContext context) {
    // FREE Google Noto Animated Emoji - bina download ke
    List<Map<String, String>> lottieEmojis = [
      {"name": "Hasne wala", "url": noto("1f602")}, // 😂
      {"name": "Rone wala", "url": noto("1f62d")}, // 😭
      {"name": "Dil wala", "url": noto("1f60d")}, // 😍
      {"name": "Aag", "url": noto("1f525")}, // 🔥
      {"name": "Gussa", "url": noto("1f621")}, // 😡
      {"name": "Cool", "url": noto("1f60e")}, // 😎
      {"name": "Party", "url": noto("1f973")}, // 🥳
      {"name": "Sochne wala", "url": noto("1f914")}, // 🤔
    ];

    List<String> normalEmojis = ["😍", "😂", "❤️", "🔥", "👑", "🎉", "😎", "😭"];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(
        color: Color(0xFF1A0B30),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Hilne Wale Emoji - FREE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10),
            itemCount: lottieEmojis.length,
            itemBuilder: (c, i) => GestureDetector(
              onTap: () => onPick(lottieEmojis[i]["url"]!),
              child: Container(
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Lottie.network(lottieEmojis[i]["url"]!)),
                    Text(lottieEmojis[i]["name"]!, style: const TextStyle(color: Colors.white70, fontSize: 9)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text("Normal Emoji", style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10),
            itemCount: normalEmojis.length,
            itemBuilder: (c, i) => GestureDetector(
              onTap: () => onPick(normalEmojis[i]),
              child: Container(
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text(normalEmojis[i], style: const TextStyle(fontSize: 30, decoration: TextDecoration.none))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}