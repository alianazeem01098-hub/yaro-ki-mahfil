import 'package:flutter/material.dart';
import 'package:animated_emoji/animated_emoji.dart';

class EmojiBox extends StatelessWidget {
  final Function(AnimatedEmojis) onPick;
  const EmojiBox({super.key, required this.onPick});

  @override
  Widget build(BuildContext context) {
    List<AnimatedEmojis> list = [
      AnimatedEmojis.joy,
      AnimatedEmojis.heart,
      AnimatedEmojis.fire,
      AnimatedEmojis.party,
      AnimatedEmojis.smile,
      AnimatedEmojis.rofl,
      AnimatedEmojis.kiss,
      AnimatedEmojis.sunglasses,
      AnimatedEmojis.clap,
      AnimatedEmojis.star,
    ];
    return SizedBox(
      height: 220,
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5),
        itemCount: list.length,
        itemBuilder: (c, i) => GestureDetector(
          onTap: () => onPick(list[i]),
          child: Center(child: AnimatedEmoji(list[i], size: 40)),
        ),
      ),
    );
  }
}