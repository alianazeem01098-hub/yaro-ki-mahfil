import 'package:flutter/material.dart';
class RoomPage extends StatefulWidget {
  final String title; const RoomPage({super.key, required this.title});
  @override State<RoomPage> createState() => _RoomPageState();
}
class _RoomPageState extends State<RoomPage> {
  List<String> chats = ['Ayesha: Assalamualaikum everyone!', 'Bilal: Voice is so clear mashaAllah', 'Noor: Beautiful mahfil, love the vibes', 'Hamza: Playing something?', 'Sara sent a Rose to Host', '【entity-Zara¦canonical_name=Zara】: PK time at 10?'];
  TextEditingController c = TextEditingController();
  @override Widget build(BuildContext context) {
    return Scaffold(backgroundColor: const Color(0xFF2A1052),
      appBar: AppBar(backgroundColor: const Color(0xFF2A1052), elevation: 0, automaticallyImplyLeading: false,
        title: Row(children: [
          IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20), onPressed: () => Navigator.pop(context)),
          const CircleAvatar(radius: 20, child: Icon(Icons.person)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis), const Text('Room ID 88210  •  1.2K', style: TextStyle(fontSize: 12, color: Colors.white70))])),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, padding: const EdgeInsets.symmetric(horizontal: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))), onPressed: () {}, child: const Text('Follow')),
          IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
        ])),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, childAspectRatio: 0.9), itemCount: 8, itemBuilder: (_, i) => Column(children: [Stack(alignment: Alignment.topCenter, children: [Container(width: 62, height: 62, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: i == 0 ? Colors.amber : Colors.white24, width: 2)), child: const CircleAvatar(backgroundColor: Colors.white12, child: Icon(Icons.person, color: Colors.white70))), if (i == 0) const Positioned(top: -4, child: Text('👑', style: TextStyle(fontSize: 20)))]), const SizedBox(height: 4), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: i == 0 ? Colors.amber : Colors.white12, borderRadius: BorderRadius.circular(20)), child: Text(i == 0 ? 'Host' : 'Empty', style: const TextStyle(fontSize: 11, color: Colors.white))), if (i == 0) const Text('❤️ 2.5K', style: TextStyle(color: Colors.white, fontSize: 11))]))),
        Expanded(child: ListView.builder(itemCount: chats.length, itemBuilder: (_, i) => Container(margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)), child: Text(chats[i], style: const TextStyle(color: Colors.white))))),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Row(children: [Expanded(child: TextField(controller: c, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Say something...', hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none), suffixIcon: const Icon(Icons.emoji_emotions, color: Colors.white70)))), IconButton(icon: const Icon(Icons.send, color: Colors.pink), onPressed: () { if (c.text.trim().isNotEmpty) setState(() { chats.add('Tum: ${c.text.trim()}'); c.clear(); }); })])),
        const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [Column(children: [Icon(Icons.chat, color: Colors.white), Text('Chat', style: TextStyle(color: Colors.white, fontSize: 11))]), Column(children: [Icon(Icons.mic, color: Colors.white), Text('Mic', style: TextStyle(color: Colors.white, fontSize: 11))]), Column(children: [Icon(Icons.card_giftcard, color: Colors.white), Text('Gift', style: TextStyle(color: Colors.white, fontSize: 11))]), Column(children: [Text('PK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)), Text('PK', style: TextStyle(color: Colors.white, fontSize: 11))]), Column(children: [Icon(Icons.emoji_emotions, color: Colors.white), Text('Emoji', style: TextStyle(color: Colors.white, fontSize: 11))])])),
      ]));
  }
}