import 'package:flutter/material.dart';
import 'room_entry.dart';

class EmojiRoomPage extends StatefulWidget {
  const EmojiRoomPage({super.key});

  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> {
  bool showEntry = true;
  String myUserName = "Yaar";
  List<String?> seats = List.filled(8, null);
  List<String> messages = ["Welcome to Yaro Ki Mahfil 🔥"];
  TextEditingController chatController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Panther entry 4 sec baad apne aap hat jayegi
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) setState(() => showEntry = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A0033), Color(0xFF3D0066)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          Column(
            children: [
              // Top Bar - Room DP, Naam, ID
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.white,
                        child: Text("Y", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("Room ID: 123456", style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                      const Spacer(),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.settings, color: Colors.white)),
                    ],
                  ),
                ),
              ),

              // Seats - 8 Seat
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.9,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    bool isHost = index == 0;
                    bool isEmpty = seats[index] == null;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isEmpty) seats[index] = myUserName;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(16),
                          border: isHost ? Border.all(color: Colors.amber, width: 2) : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isHost) const Text("👑", style: TextStyle(fontSize: 18)),
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: Colors.white24,
                              child: Text(
                                isEmpty ? "+" : seats[index]![0],
                                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isEmpty ? "Khali Seat" : seats[index]!,
                              style: const TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Chat List
              SizedBox(
                height: 120,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: messages.length,
                  itemBuilder: (context, i) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(messages[i], style: const TextStyle(color: Colors.white, fontSize: 13)),
                    );
                  },
                ),
              ),

              // Bottom Buttons - Chat, Mic, Gift, PK, Emoji
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: chatController,
                        decoration: InputDecoration(
                          hintText: "Chat karo...",
                          hintStyle: const TextStyle(color: Colors.white54),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.15),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        ),
                        style: const TextStyle(color: Colors.white),
                        onSubmitted: (v) {
                          if (v.isNotEmpty) {
                            setState(() {
                              messages.add("$myUserName: $v");
                              chatController.clear();
                            });
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    _bottomBtn(Icons.mic, "Mic"),
                    const SizedBox(width: 8),
                    _bottomBtn(Icons.card_giftcard, "Gift"),
                    const SizedBox(width: 8),
                    _bottomBtn(Icons.emoji_emotions, "Emoji"),
                  ],
                ),
              ),
            ],
          ),

          // PANTHER ENTRY - Bilkul Transparent, Room ke andar
          // VIP / SVIP / KING wala yahan se pura hata diya hai
          if (showEntry)
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => showEntry = false),
                child: Container(
                  color: Colors.transparent,
                  child: const Center(
                    child: RoomEntryPanther(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bottomBtn(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: Colors.white.withOpacity(0.2),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
      ],
    );
  }
}