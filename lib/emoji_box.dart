import 'package:flutter/material.dart';

class EmojiBox extends StatefulWidget {
  final Function(String) onPick;
  const EmojiBox({super.key, required this.onPick});
  @override
  State<EmojiBox> createState() => _EmojiBoxState();
}

class _EmojiBoxState extends State<EmojiBox> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  final List<String> list = [
    // Hasne wale - hilte hue
    "😂","🤣","😹","😆","😅","😜","😝","😛","😋","😁",
    // Dance karne wale - nachte hue
    "💃","🕺","👯","👯‍♀️","🪩","🎶","🎵","🎤","🎧","💃🕺",
    // Gudda-Guddiya - chalti hui
    "🧸","🪆","👰","🤵","👩‍❤️‍👨","👩‍❤️‍💋‍👨","💏","💋","❤️","😍",
    // Gulab dene wali guddiya - fool deti hui
    "🌹","💐","🌷","🌸","🌺","🥀","🌻","💌","👩‍❤️‍💋‍👨","🌹💃",
    // Masti wale
    "🔥","👑","🚀","🎁","🎉","🥳","😎","🦁","🐯","🦄",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 380,
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(color: Color(0xFF1A0B30), borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [
            Text("✨ Animated Emoji - 50", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            Spacer(),
            Text("Seat pe dikhega", style: TextStyle(color: Color(0xFFFFD700), fontSize: 12)),
          ]),
          const SizedBox(height: 4),
          const Text("Hasne wale • Dance wale • Gudda-Guddiya • Gulab dene wali", style: TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 10, crossAxisSpacing: 10),
              itemCount: list.length,
              itemBuilder: (c, i) => GestureDetector(
                onTap: () => widget.onPick(list[i]),
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (c, child) => Transform.translate(
                    offset: Offset(0, -3 * _ctrl.value),
                    child: child,
                  ),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                    child: Center(child: Text(list[i], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none))),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}