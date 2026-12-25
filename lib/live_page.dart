import 'package:flutter/material.dart';
import 'room_page.dart';
class LivePage extends StatelessWidget {
  const LivePage({super.key});
  final lives = const [
    {'t':'Mahfil Room','s':'Gupshup aur purani yaadein','n':'2.4k','h':'Ayesha'},
    {'t':'Music Adda','s':'Old songs, naye addaz','n':'1.8k','h':'Bilal'},
    {'t':'Yaro Wali Baat','s':'Dil ki baat, bina jhijhak','n':'986','h':'Noor'},
    {'t':'Gaming Zone','s':'Free Fire, BGMI aur dosti','n':'1.2k','h':'Hamza'},
  ];
  @override Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Live', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
      const Text('Abhi live hai, join kar le', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 12),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(20)), child: Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('🔴 LIVE NOW', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(height: 6), Text('Mahfil Room - 2.4k listening', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)), Text('Ayesha is hosting', style: TextStyle(color: Colors.white70))])), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white), onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room'))); }, child: const Text('Join Live', style: TextStyle(color: Colors.pink)))])),
      const SizedBox(height: 16),
      const Text('All Live Rooms', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
      const SizedBox(height: 12),
      ...lives.map((l) => Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [Stack(children: [Container(width: 80, height: 80, decoration: BoxDecoration(color: Colors.purple[200], borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.live_tv, size: 40, color: Colors.purple)), Positioned(top: 4, left: 4, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)), child: const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))))]), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l['t']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)), Text(l['s']!, style: const TextStyle(color: Colors.black54)), const SizedBox(height: 6), Text('Host: ${l['h']} • ${l['n']} watching', style: const TextStyle(color: Colors.black54))])), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, foregroundColor: Colors.white), onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: l['t']!))); }, child: const Text('Join', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))]))),
    ]);
  }
}