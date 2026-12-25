import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: const Color(0xFF2A1052)),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int i = 0;
  String roomName = '';
  String familyName = '';
  String myName = '';
  final roomCtrl = TextEditingController();
  final familyCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final postCtrl = TextEditingController();
  List<String> posts = [];

  void showModal(String title, TextEditingController ctrl, VoidCallback onSave, String hint) {
    showModalBottomSheet(context: context, backgroundColor: const Color(0xFF3A1A5E),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          // DP Change Option
          Row(children: [
            const CircleAvatar(radius: 28, child: Icon(Icons.person, size: 30)),
            const SizedBox(width: 12),
            ElevatedButton(onPressed: () {}, child: const Text('DP Change')),
          ]),
          const SizedBox(height: 16),
          TextField(controller: ctrl, style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Colors.white54),
              filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
            onPressed: () { onSave(); Navigator.pop(context); }, child: const Text('Save'))),
          const SizedBox(height: 10),
        ])),
    );
  }

  Widget emptyBox(String text, String btn, VoidCallback onTap) {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(text, style: const TextStyle(fontSize: 20, color: Colors.white70), textAlign: TextAlign.center),
      const SizedBox(height: 20),
      ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)),
        onPressed: onTap, child: Text(btn)),
    ]));
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      // 1. HOME - jaisa 5 naksha me tha
      Column(children: [
        Padding(padding: const EdgeInsets.all(16),
          child: TextField(decoration: InputDecoration(hintText: 'Search...', hintStyle: const TextStyle(color: Colors.white54),
            prefixIcon: const Icon(Icons.search, color: Colors.white54), filled: true, fillColor: Colors.white12,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)))),
        Expanded(child: roomName.isEmpty
          ? emptyBox('Koi Room nahi hai\nRoom banao', 'Room Banao', () => showModal('Room Banao', roomCtrl, () => setState(() => roomName = roomCtrl.text), 'Room ka naam likho'))
          : ListTile(leading: const CircleAvatar(child: Icon(Icons.mic)), title: Text(roomName), subtitle: const Text('Live'), onTap: () => setState(() => i = 1))),
      ]),
      // 2. ROOM
      roomName.isEmpty
        ? emptyBox('Koi Room nahi hai', 'Room Banao', () => showModal('Room Banao', roomCtrl, () => setState(() => roomName = roomCtrl.text), 'Room ka naam likho'))
        : Column(children: [
            ListTile(leading: const CircleAvatar(child: Icon(Icons.mic)), title: Text(roomName), trailing: IconButton(icon: const Icon(Icons.settings), onPressed: () {})),
            const SizedBox(height: 20),
            Wrap(spacing: 16, runSpacing: 16, alignment: WrapAlignment.center,
              children: List.generate(8, (idx) => Column(children: [
                CircleAvatar(radius: 32, backgroundColor: Colors.white12, child: Text(idx == 0 ? 'Host' : 'Empty', style: const TextStyle(fontSize: 11))),
                const SizedBox(height: 4), Text(idx == 0 ? 'Host' : 'Seat ${idx + 1}', style: const TextStyle(fontSize: 12)),
              ]))),
            const Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: const [
              Icon(Icons.chat, color: Colors.white), Icon(Icons.mic, color: Colors.white),
              Icon(Icons.card_giftcard, color: Colors.white), Icon(Icons.emoji_emotions, color: Colors.white),
            ]),
            const SizedBox(height: 16),
          ]),
      // 3. FAMILY
      familyName.isEmpty
        ? emptyBox('Koi Family nahi hai', 'Family Banao', () => showModal('Family Banao', familyCtrl, () => setState(() => familyName = familyCtrl.text), 'Family ka naam likho'))
        : ListTile(leading: const CircleAvatar(child: Icon(Icons.family_restroom)), title: Text(familyName), subtitle: const Text('Members: 1')),
      // 4. MOMENTS
      Column(children: [
        Padding(padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(child: TextField(controller: postCtrl, style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(hintText: 'Post likho...', hintStyle: TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)))),
            IconButton(icon: const Icon(Icons.send, color: Colors.pink), onPressed: () { if (postCtrl.text.isNotEmpty) setState(() { posts.insert(0, postCtrl.text); postCtrl.clear(); }); }),
          ])),
        Expanded(child: posts.isEmpty
          ? const Center(child: Text('Koi Post nahi hai', style: TextStyle(color: Colors.white70)))
          : ListView(children: posts.map((p) => Card(color: Colors.white12, margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(title: Text(p, style: const TextStyle(color: Colors.white)),
                subtitle: Row(children: [IconButton(icon: const Icon(Icons.favorite_border, color: Colors.white70), onPressed: () {}), IconButton(icon: const Icon(Icons.comment, color: Colors.white70), onPressed: () {})])))).toList())),
      ]),
      // 5. PROFILE
      Column(children: [
        const SizedBox(height: 30),
        Stack(children: [const CircleAvatar(radius: 55, child: Icon(Icons.person, size: 60)),
          Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 18, backgroundColor: Colors.pink, child: IconButton(icon: const Icon(Icons.edit, size: 16), onPressed: () => showModal('Profile', nameCtrl, () => setState(() => myName = nameCtrl.text), 'Apna naam likho'))))]),
        const SizedBox(height: 16),
        Text(myName.isEmpty ? 'Naam likho' : myName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ElevatedButton(onPressed: () => showModal('Profile', nameCtrl, () => setState(() => myName = nameCtrl.text), 'Apna naam likho'), child: const Text('Naam / DP Change')),
        const SizedBox(height: 20),
        const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [Text('Diamonds\n0'), Text('Coins\n0'), Text('Level\n1')]),
      ]),
    ];

    return Scaffold(
      body: SafeArea(child: pages[i]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: i, onTap: (v) => setState(() => i = v),
        type: BottomNavigationBarType.fixed, backgroundColor: const Color(0xFF1E0838),
        selectedItemColor: Colors.pink, unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.meeting_room), label: 'Room'),
          BottomNavigationBarItem(icon: Icon(Icons.family_restroom), label: 'Family'),
          BottomNavigationBarItem(icon: Icon(Icons.photo), label: 'Moments'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}