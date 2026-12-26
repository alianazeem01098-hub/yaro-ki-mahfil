import 'package:flutter/material.dart';
import 'app_design.dart';
import 'room_page.dart';
import 'live_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(
        backgroundColor: AppDesign.bg,
        title: const Text('Yaro Ki Mahfil', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications, color: Colors.white)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Welcome Yaar!', style: AppDesign.title(22)),
          const SizedBox(height: 4),
          Text('Aaj kya karna hai? Live me jao ya Room me baitho.', style: AppDesign.small(14)),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LivePage())),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppDesign.pink, borderRadius: BorderRadius.circular(20)),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LIVE NOW', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('Yaar log abhi live hai, jaake suno.', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room'))),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: AppDesign.darkCard(),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mahfil Room', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('Neeche mic wale button se apna Room banao.', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Popular Rooms', style: AppDesign.title(18)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppDesign.darkCard(),
            child: Row(
              children: [
                const CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.mic, color: Colors.white)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Yaro Wali Baat', style: AppDesign.normal(16)),
                      Text('12 online • Live', style: AppDesign.small(12)),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppDesign.pink),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Yaro Wali Baat'))),
                  child: const Text('Join', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}