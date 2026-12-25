import 'package:flutter/material.dart';
import 'app_design.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: AppDesign.bg),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int tab = 0;
  List<String> rooms = [];
  TextEditingController roomName = TextEditingController();

  void addRoom() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF3A1A5E),
        title: const Text('Room Banao', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: roomName,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(hintText: 'Room ka naam', hintStyle: TextStyle(color: Colors.white54)),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Band')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppDesign.pink),
            onPressed: () {
              if (roomName.text.trim().isNotEmpty) {
                setState(() => rooms.add(roomName.text.trim()));
                roomName.clear();
              }
              Navigator.pop(context);
            },
            child: const Text('Banao'),
          ),
        ],
      ),
    );
  }

  Widget homeTab() {
    if (rooms.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Koi Room nahi hai', style: AppDesign.title(20)),
          const SizedBox(height: 8),
          Text('Room banao', style: AppDesign.small(14)),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppDesign.pink),
            onPressed: addRoom,
            child: const Text('Room Banao'),
          ),
        ]),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: rooms.length,
      itemBuilder: (_, i) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: AppDesign.darkCard(),
        child: Row(children: [
          const CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.meeting_room, color: Colors.white)),
          const SizedBox(width: 12),
          Expanded(child: Text(rooms[i], style: AppDesign.title(16))),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white70),
        ]),
      ),
    );
  }

  Widget simpleTab(String t) => Center(child: Text(t, style: AppDesign.title(20)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(child: tab == 0 ? homeTab() : tab == 1 ? simpleTab('Room Page') : tab == 2 ? simpleTab('Family Page') : tab == 3 ? simpleTab('Moments Page') : simpleTab('Profile Page')),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: const Color(0xFF1E0838),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              IconButton(icon: Icon(Icons.home, color: tab == 0 ? Colors.pink : Colors.white70), onPressed: () => setState(() => tab = 0)),
              IconButton(icon: Icon(Icons.meeting_room, color: tab == 1 ? Colors.pink : Colors.white70), onPressed: () => setState(() => tab = 1)),
              IconButton(icon: Icon(Icons.family_restroom, color: tab == 2 ? Colors.pink : Colors.white70), onPressed: () => setState(() => tab = 2)),
              IconButton(icon: Icon(Icons.photo, color: tab == 3 ? Colors.pink : Colors.white70), onPressed: () => setState(() => tab = 3)),
              IconButton(icon: Icon(Icons.person, color: tab == 4 ? Colors.pink : Colors.white70), onPressed: () => setState(() => tab = 4)),
            ]),
          ),
        ]),
      ),
    );
  }
}