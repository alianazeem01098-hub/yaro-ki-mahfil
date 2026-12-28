import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmojiBox extends StatelessWidget {
  final Function(String) onEmojiSelected;
  const EmojiBox({super.key, required this.onEmojiSelected});

  static String noto(String code) =>
      "https://raw.githubusercontent.com/googlefonts/noto-emoji/main/animated/$code.gif";

  static final List<Map<String, String>> lottieEmojis = [
    {"name": "Hasne wala", "url": noto("1f602")},
    {"name": "Rone wala", "url": noto("1f62d")},
    {"name": "Dil wala", "url": noto("1f60d")},
    {"name": "Aag", "url": noto("1f525")},
    {"name": "Gussa", "url": noto("1f621")},
    {"name": "Cool", "url": noto("1f60e")},
    {"name": "Party", "url": noto("1f973")},
    {"name": "Sochne wala", "url": noto("1f914")},
    {"name": "Udaas", "asset": "assets/Sad_Emoji_1.json"},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: lottieEmojis.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, i) {
          final item = lottieEmojis[i];
          final isAsset = item.containsKey("asset");

          return InkWell(
            onTap: () => onEmojiSelected(item["name"]!),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 48,
                  width: 48,
                  child: Center(
                    child: isAsset
                        ? Lottie.asset(item["asset"]!, fit: BoxFit.contain)
                        : Lottie.network(item["url"]!, fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item["name"]!,
                  style: const TextStyle(fontSize: 11),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}