import 'package:flutter/material.dart';
import 'app_design.dart';
import 'room_page.dart';

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  List<Map<String, dynamic>> lives = [
    {'name': 'Yaar Live 1', 'viewers': '1.2k', 'color': Colors.pink},
    {'name': 'Mahfil Night', 'viewers': '856', 'color': Colors.purple},
    {'name': 'Singing Room', 'viewers': '2.1k', 'color': Colors.orange},
    {'name': 'Chai Pe Charcha', 'viewers': '540', 'color': Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Live', style: TextStyle(color: Colors.white))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(color: AppDesign.pink, borderRadius: BorderRadius.circular(20)),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.live_tv, size: 50, color: Colors.white),
                  SizedBox(height: 8),
                  Text('LIVE - Yaar bol raha hai', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Aur Live Wale', style: AppDesign.title(18)),
          const SizedBox(height: 10),
          ...lives.map((l) => GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: l['name']))),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: AppDesign.darkCard(),
                  child: Row(
                    children: [
                      CircleAvatar(radius: 28, backgroundColor: l['color'], child: const Icon(Icons.person, color: Colors.white)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l['name'], style: AppDesign.normal(16)),
                            Text('${l['viewers']} dekh rahe hai', style: AppDesign.small(12)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                        child: const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}