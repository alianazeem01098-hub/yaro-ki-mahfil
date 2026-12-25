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
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.amber, width: 3)),
                  child: const CircleAvatar(radius: 55, backgroundImage: NetworkImage('https://i.pravatar.cc/300')),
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
            const Text('ID 20007', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(20)), child: const Text('Lv 1', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                const SizedBox(width: 10),
                Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(20)), child: const Text('VIP', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 20),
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
                    children: List.generate(8, (i) => CircleAvatar(radius: 18, backgroundColor: Colors.white24, child: i == 0 ? const CircleAvatar(radius: 16, backgroundImage: NetworkImage('https://i.pravatar.cc/100')) : const Icon(Icons.add, color: Colors.white, size: 16))),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14)), child: const Row(children: [Text('💎', style: TextStyle(fontSize: 22)), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Diamonds', style: TextStyle(color: Colors.white70, fontSize: 12)), Text('1250', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])]))),
                  const SizedBox(width: 12),
                  Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14)), child: const Row(children: [Text('🪙', style: TextStyle(fontSize: 22)), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Coins', style: TextStyle(color: Colors.white70, fontSize: 12)), Text('5600', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])]))),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                children: const [
                  _Grid(Icons.meeting_room, 'My Room'),
                  _Grid(Icons.family_restroom, 'My Family'),
                  _Grid(Icons.backpack, 'My Bag'),
                  _Grid(Icons.card_giftcard, 'My Pack'),
                  _Grid(Icons.store, 'Shop'),
                  _Grid(Icons.star, 'VIP Center'),
                  _Grid(Icons.settings, 'Settings'),
                  _Grid(Icons.emoji_events, 'My Level'),
                  _Grid(Icons.card_giftcard_outlined, 'My Gifts'),
                  _Grid(Icons.photo, 'My Moments'),
                  _Grid(Icons.leaderboard, 'My Ranking'),
                  _Grid(Icons.task, 'My Tasks'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final IconData icon; final String label;
  const _Grid(this.icon, this.label);
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: Colors.white, size: 26)),
      const SizedBox(height: 6),
      Text(label, style: const TextStyle(color: Colors.white, fontSize: 11), textAlign: TextAlign.center),
    ]);
  }
}