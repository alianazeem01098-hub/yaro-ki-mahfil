import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A0A4A),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            // Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: const Text('Edit Profile', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // DP + Crown
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.amber, width: 3)),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
                  ),
                ),
                const Positioned(top: -4, child: Text('👑', style: TextStyle(fontSize: 28))),
                Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.camera_alt, size: 16, color: Colors.black),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('love kush', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(width: 6),
                Icon(Icons.verified, color: Colors.pink, size: 20),
              ],
            ),
            const SizedBox(height: 4),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('ID 20007', style: TextStyle(color: Colors.white70, fontSize: 14)),
                SizedBox(width: 6),
                Icon(Icons.copy, color: Colors.white70, size: 14),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _pill('Lv 1', Colors.pink, Colors.white),
                const SizedBox(width: 10),
                _pill('VIP', Colors.amber, Colors.black),
              ],
            ),
            const SizedBox(height: 20),
            // Meri 8 DP
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Meri 8 DP', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(8, (i) => CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white24,
                      child: i == 0
                          ? const CircleAvatar(radius: 16, backgroundImage: NetworkImage('https://i.pravatar.cc/100'))
                          : const Icon(Icons.add, color: Colors.white, size: 16),
                    )),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Diamonds + Coins
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _money('💎', 'Diamonds', '1250')),
                  const SizedBox(width: 12),
                  Expanded(child: _money('🪙', 'Coins', '5600')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 12 Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                childAspectRatio: 0.9,
                children: [
                  _grid(Icons.meeting_room, 'My Room'),
                  _grid(Icons.family_restroom, 'My Family'),
                  _grid(Icons.backpack, 'My Bag'),
                  _grid(Icons.card_giftcard, 'My Pack'),
                  _grid(Icons.store, 'Shop'),
                  _grid(Icons.star, 'VIP Center'),
                  _grid(Icons.settings, 'Settings'),
                  _grid(Icons.emoji_events, 'My Level'),
                  _grid(Icons.card_giftcard_outlined, 'My Gifts'),
                  _grid(Icons.photo, 'My Moments'),
                  _grid(Icons.leaderboard, 'My Ranking'),
                  _grid(Icons.task, 'My Tasks'),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _pill(String t, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(t, style: TextStyle(color: fg, fontWeight: FontWeight.bold)),
    );
  }

  static Widget _money(String e, String label, String val) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Text(e, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ]),
          const Spacer(),
          const Icon(Icons.add_circle, color: Colors.amber),
        ],
      ),
    );
  }

  static Widget _grid(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: Colors.white, size: 26),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 11), textAlign: TextAlign.center),
      ],
    );
  }
}