import 'package:flutter/material.dart';
class RoomPage extends StatefulWidget {
  final String title; const RoomPage({super.key, required this.title});
  @override State<RoomPage> createState() => _RoomPageState();
}
class _RoomPageState extends State<RoomPage> {
  String roomName = 'Mahfil Room';
  Color bgColor = const Color(0xFF2A1052);
  String roomDp = '';
  int seatCount = 8;
  bool isMuted = false;
  bool isPkOn = false;
  List<String> gifters = ['A', 'S', 'N'];
  List<String> members = ['love kush (Host)', 'Ayesha', 'Bilal', 'Noor', 'Ravi', 'Sana'];
  List<String> blocked = ['Fake User 1'];
  List<String> kicked = ['Fake User 2'];
  List<Map<String,String>> chats = [{'name':'Ayesha','msg':'Hello everyone ❤️'},{'name':'Bilal','msg':'Nice room 🔥'}];
  List<String> seated = ['love kush', '', '', '', '', '', '', '', '', '', '', ''];
  final TextEditingController chatCtrl = TextEditingController();
  final TextEditingController nameCtrl = TextEditingController();
  void openSettings() {
    nameCtrl.text = roomName;
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (_) => Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, right: 16, top: 16), child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Text('Room Settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), const Spacer(), IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context))]),
      const SizedBox(height: 12), const Text('Room Ka Naam', style: TextStyle(fontWeight: FontWeight.bold)),
      TextField(controller: nameCtrl, decoration: InputDecoration(hintText: 'Room naam likho', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
      const SizedBox(height: 8),
      ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), onPressed: () { setState(() => roomName = nameCtrl.text.isEmpty ? roomName : nameCtrl.text); Navigator.pop(context); }, child: const Text('Naam Save Karo', style: TextStyle(color: Colors.white))),
      const SizedBox(height: 12), const Text('Room DP', style: TextStyle(fontWeight: FontWeight.bold)),
      Row(children: [const CircleAvatar(radius: 28, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white)), const SizedBox(width: 10), ElevatedButton(onPressed: () { setState(() => roomDp = 'new'); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Room DP badal di gayi'))); }, child: const Text('DP Badlo'))]),
      const SizedBox(height: 12), const Text('Room Background', style: TextStyle(fontWeight: FontWeight.bold)),
      Row(children: [for (var c in [const Color(0xFF2A1052), Colors.black, Colors.teal, Colors.pink, Colors.blue]) GestureDetector(onTap: () => setState(() => bgColor = c), child: Container(width: 40, height: 40, margin: const EdgeInsets.only(right: 8), decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: Colors.grey))))]),
      const SizedBox(height: 12), const Text('Seat Kam / Jyada', style: TextStyle(fontWeight: FontWeight.bold)),
      Row(children: [IconButton(icon: const Icon(Icons.remove_circle, color: Colors.purple), onPressed: () => setState(() { if (seatCount > 2) seatCount--; })), Text('$seatCount Seats', style: const TextStyle(fontWeight: FontWeight.bold)), IconButton(icon: const Icon(Icons.add_circle, color: Colors.purple), onPressed: () => setState(() { if (seatCount < 12) seatCount++; }))]),
      const SizedBox(height: 12),
      _setTile(Icons.group, 'Member List', members.join(', ')),
      _setTile(Icons.admin_panel_settings, 'Admin Dena', 'love kush ko Admin banao'),
      _setTile(Icons.block, 'Block Se Nikalna', blocked.isEmpty ? 'Koi block nahi' : blocked.join(', '), onTap: () => setState(() => blocked.clear())),
      _setTile(Icons.person_off, 'Kick Se Nikalna', kicked.isEmpty ? 'Koi kick nahi' : kicked.join(', '), onTap: () => setState(() => kicked.clear())),
      const SizedBox(height: 20),
    ]))));
  }
  Widget _setTile(IconData i, String t, String s, {VoidCallback? onTap}) => ListTile(leading: CircleAvatar(backgroundColor: Colors.purple.shade50, child: Icon(i, color: Colors.purple)), title: Text(t), subtitle: Text(s), trailing: const Icon(Icons.arrow_forward_ios, size: 14), onTap: onTap);
  void openGift() {
    showModalBottomSheet(context: context, backgroundColor: Colors.white, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (_) => Padding(padding: const EdgeInsets.all(16), child: Column(mainAxisSize: MainAxisSize.min, children: [const Text('Gift Bhejo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 12), GridView.count(shrinkWrap: true, crossAxisCount: 4, children: [for (var g in ['🌹','❤️','👑','💎','🎁','🔥','⭐','💰']) GestureDetector(onTap: () { Navigator.pop(context); setState(() { if (!gifters.contains('You')) gifters.insert(0, 'You'); }); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gift bheja: $g'))); }, child: Container(margin: const EdgeInsets.all(6), decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)), child: Center(child: Text(g, style: const TextStyle(fontSize: 32)))))]))));
  }
  void openEmoji() {
    showModalBottomSheet(context: context, backgroundColor: Colors.white, builder: (_) => Padding(padding: const EdgeInsets.all(16), child: Wrap(children: [for (var e in ['😂','❤️','🔥','👏','😍','🎉','😮','👍']) GestureDetector(onTap: () { Navigator.pop(context); setState(() => chats.add({'name':'You','msg':e})); }, child: Padding(padding: const EdgeInsets.all(10), child: Text(e, style: const TextStyle(fontSize: 30))))]))));
  }
  @override Widget build(BuildContext context) {
    return Scaffold(backgroundColor: bgColor, appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
      title: Row(children: [CircleAvatar(backgroundColor: Colors.white, child: Text(roomDp.isEmpty ? roomName[0].toUpperCase() : '📷', style: const TextStyle(fontSize: 18))), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(roomName, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis), const Text('ID: 7767 • Live', style: TextStyle(color: Colors.white70, fontSize: 12))]))]),
      actions: [
        Row(children: [for (var g in gifters.take(3)) Container(margin: const EdgeInsets.only(right: 2), child: CircleAvatar(radius: 14, backgroundColor: Colors.amber, child: Text(g, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))]),
        const SizedBox(width: 6),
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(20)), child: const Text('+ Follow', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
        IconButton(icon: const Icon(Icons.check_circle, color: Colors.greenAccent, size: 28), onPressed: openSettings, tooltip: 'Room Settings'),
      ]),
      body: Column(children: [
        Container(padding: const EdgeInsets.all(12), child: GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4), itemCount: seatCount, itemBuilder: (_, i) {
          bool has = seated[i].isNotEmpty;
          return Column(children: [Stack(children: [CircleAvatar(radius: 28, backgroundColor: i == 0 ? Colors.amber : Colors.white24, child: Icon(has ? Icons.person : Icons.add, color: Colors.white, size: 28)), if (i == 0) const Positioned(right: 0, top: 0, child: Text('👑', style: TextStyle(fontSize: 16)))]), const SizedBox(height: 4), Text(has ? seated[i] : 'Khali Seat', style: const TextStyle(color: Colors.white, fontSize: 11), overflow: TextOverflow.ellipsis)]);
        })),
        Expanded(child: Container(decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))), child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: chats.length, itemBuilder: (_, i) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [CircleAvatar(radius: 14, backgroundColor: Colors.purple, child: Text(chats[i]['name']![0], style: const TextStyle(color: Colors.white))), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(chats[i]['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(chats[i]['msg']!)]))]))))),
        Container(color: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Row(children: [
          Expanded(child: TextField(controller: chatCtrl, decoration: InputDecoration(hintText: 'Chat likho...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)), contentPadding: const EdgeInsets.symmetric(horizontal: 12)))),
          IconButton(icon: const Icon(Icons.send, color: Colors.purple), onPressed: () { if (chatCtrl.text.trim().isEmpty) return; setState(() { chats.add({'name':'You','msg':chatCtrl.text}); chatCtrl.clear(); }); }),
          IconButton(icon: Icon(isMuted ? Icons.mic_off : Icons.mic, color: isMuted ? Colors.red : Colors.purple), onPressed: () => setState(() => isMuted = !isMuted)),
          IconButton(icon: const Icon(Icons.card_giftcard, color: Colors.pink), onPressed: openGift),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: isPkOn ? Colors.red : Colors.orange), onPressed: () => setState(() => isPkOn = !isPkOn), child: Text(isPkOn ? 'PK ON' : 'PK', style: const TextStyle(color: Colors.white))),
          IconButton(icon: const Icon(Icons.emoji_emotions, color: Colors.amber), onPressed: openEmoji),
        ])),
      ]));
  }
}