import 'package:flutter/material.dart';

class RoomPage extends StatefulWidget {
  final String title;
  const RoomPage({super.key, this.title = 'Mahfil Room'});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  Color hostColor = Colors.purple;
  Color bgColor1 = const Color(0xFF2D1B69);
  Color bgColor2 = const Color(0xFF11998E);
  String selectedGift = 'Rose';
  String selectedPk = 'PK - 10';
  String hostEmoji = '👑';

  void pickHostDp() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Host DP Chunno',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: ['👑', '🔥', '😎', '🦁', '💎', '🌟'].map((e) {
                return GestureDetector(
                  onTap: () {
                    setState(() => hostEmoji = e);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Colors.white24),
                    child: Center(
                        child: Text(e, style: const TextStyle(fontSize: 26))),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void pickBg() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Background Chunno',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: [
                [const Color(0xFF2D1B69), const Color(0xFF11998E)],
                [Colors.pink, Colors.orange],
                [Colors.blue, Colors.purple],
                [Colors.black, Colors.red],
              ].map((pair) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      bgColor1 = pair[0];
                      bgColor2 = pair[1];
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: pair),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Settings',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.amber),
              title: const Text('Host DP Badlo',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                pickHostDp();
              },
            ),
            ListTile(
              leading: const Icon(Icons.image, color: Colors.amber),
              title: const Text('Room Background Badlo',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                pickBg();
              },
            ),
          ],
        ),
      ),
    );
  }

  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Gift Bhejo',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: ['Rose', 'Car', 'Crown', 'Diamond']
                  .map((g) => ChoiceChip(
                        label: Text(g),
                        selected: selectedGift == g,
                        onSelected: (_) {
                          setState(() => selectedGift = g);
                          Navigator.pop(context);
                        },
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  void openPk() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('PK Select Karo',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: ['PK - 10', 'PK - 20', 'PK - 40', 'PK - 60']
                  .map((p) => ChoiceChip(
                        label: Text(p),
                        selected: selectedPk == p,
                        onSelected: (_) {
                          setState(() => selectedPk = p);
                          Navigator.pop(context);
                        },
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  void openChat() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      builder: (_) => const Padding(
        padding: EdgeInsets.all(16),
        child: TextField(
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Chat likho...',
            hintStyle: TextStyle(color: Colors.white54),
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }

  Widget topGifterCircle(String t, Color c) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: [c, c.withOpacity(0.5)]),
        border: Border.all(color: Colors.amber, width: 2),
        boxShadow: [
          BoxShadow(
              color: c.withOpacity(0.6),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Center(
          child: Text(t,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [bgColor1, bgColor2]),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Text(widget.title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18)),
                    const Spacer(),
                    Row(
                      children: [
                        topGifterCircle('A', Colors.purple),
                        const SizedBox(width: 4),
                        topGifterCircle('S', Colors.blue),
                        const SizedBox(width: 4),
                        topGifterCircle('N', Colors.orange),
                      ],
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: openSettings,
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 8)
                          ],
                        ),
                        child: const Icon(Icons.settings,
                            color: Colors.black, size: 22),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(selectedPk,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  GestureDetector(
                    onTap: pickHostDp,
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(colors: [
                          Color(0xFFFFD700),
                          Color(0xFFFF6B6B),
                          Color(0xFF9B59B6)
                        ]),
                        border: Border.all(color: Colors.amber, width: 4),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.amber.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 3,
                              offset: const Offset(0, 8)),
                        ],
                      ),
                      child: Center(
                          child: Text(hostEmoji,
                              style: const TextStyle(fontSize: 50))),
                    ),
                  ),
                  GestureDetector(
                    onTap: openGift,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.amber,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.add,
                          color: Colors.black, size: 20),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text('Host',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              const Text('Tap DP to change',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                color: Colors.black.withOpacity(0.4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                        onPressed: openChat,
                        icon: const Icon(Icons.chat, color: Colors.white)),
                    IconButton(
                        onPressed: openGift,
                        icon: const Icon(Icons.card_giftcard,
                            color: Colors.white)),
                    IconButton(
                        onPressed: openPk,
                        icon: const Icon(Icons.sports_esports,
                            color: Colors.white)),
                    IconButton(
                        onPressed: openSettings,
                        icon: const Icon(Icons.emoji_emotions,
                            color: Colors.white)),
                    IconButton(
                        onPressed: openSettings,
                        icon: const Icon(Icons.settings,
                            color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}