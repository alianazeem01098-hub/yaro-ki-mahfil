import 'package:flutter/material.dart';
import 'room_page.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final rooms = const [
    {'t':'Mahfil Room','s':'Gupshup aur purani yaadein','n':'2.4k'},
    {'t':'Music Adda','s':'Old songs, naye addaz','n':'1.8k'},
    {'t':'Yaro Wali Baat','s':'Dil ki baat, bina jhijhak','n':'986'},
    {'t':'Gaming Zone','s':'Free Fire, BGMI aur dosti','n':'1.2k'},
  ];
  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Yaro Ki Mahfil', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
      const Text('Baatein, Music aur Dosti', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 12),
      TextField(decoration: InputDecoration(hintText: 'Search rooms, topics, yaro...', hintStyle: const TextStyle(color: Colors.white54), prefixIcon: const Icon(Icons.search, color: Colors.white54), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
      const SizedBox(height: 16),
      Row(children: [const Text('Live Rooms', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(width: 8), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)), child: const Text('● LIVE', style: TextStyle(fontSize: 11, color: Colors.white)))]),
      const SizedBox(height: 12),
      ...rooms.map((r) => Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [Container(width: 80, height: 80, decoration: BoxDecoration(color: Colors.purple[200], borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.music_note, size: 40, color: Colors.purple)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(r['t']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)), Text(r['s']!, style: const TextStyle(color: Colors.black54)), const SizedBox(height: 6), Text('${r['n']} listening', style: const TextStyle(color: Colors.black54))])), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage(title: r['t']!))); }, child: const Text('Join'))]))),
    ]);
  }
}