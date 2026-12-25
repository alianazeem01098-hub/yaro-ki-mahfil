import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RoomPage extends StatefulWidget {
  const RoomPage({super.key});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  File? hostDp;
  File? bgImage;
  String selectedGift = 'Rose';
  String selectedPk = 'PK - 10';
  final picker = ImagePicker();

  Future<void> pickHostDp() async {
    final x = await picker.pickImage(source: ImageSource.gallery);
    if (x != null) setState(() => hostDp = File(x.path));
  }

  Future<void> pickBg() async {
    final x = await picker.pickImage(source: ImageSource.gallery);
    if (x != null) setState(() => bgImage = File(x.path));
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
              title: const Text('Host DP - Gallery se lagao',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                pickHostDp();
              },
            ),
            ListTile(
              leading: const Icon(Icons.image, color: Colors.amber),
              title: const Text('Room Background - Gallery se lagao',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                pickBg();
              },
            ),
            ListTile(
              leading: const Icon(Icons.card_giftcard, color: Colors.amber),
              title: const Text('Gift Settings',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                openGift();
              },
            ),
            ListTile(
              leading: const Icon(Icons.sports_esports, color: Colors.amber),
              title: const Text('PK Settings',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                openPk();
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
          image: bgImage != null
              ? DecorationImage(image: FileImage(bgImage!), fit: BoxFit.cover)
              : null,
          gradient: bgImage == null
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF2D1B69), Color(0xFF11998E)])
              : null,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    const Text('MY ROOM',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18)),
                    const Spacer(),
                    // Top Gifter 3 gole - Kone pe set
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
                    // Upar gola - Settings icon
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
              // Host DP - Premium 3D Gola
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
                        border:
                            Border.all(color: Colors.amber, width: 4),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.amber.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 3,
                              offset: const Offset(0, 8)),
                          BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4)),
                        ],
                        image: hostDp != null
                            ? DecorationImage(
                                image: FileImage(hostDp!),
                                fit: BoxFit.cover)
                            : null,
                      ),
                      child: hostDp == null
                          ? const Icon(Icons.person,
                              color: Colors.white, size: 55)
                          : null,
                    ),
                  ),
                  // Follow hata kar + ka icon
                  GestureDetector(
                    onTap: openGift,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.amber,
                        border:
                            Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 6)
                        ],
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
              const Text('Tap DP to change from Gallery',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
              const Spacer(),
              // Neeche sare option - sab chalenge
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