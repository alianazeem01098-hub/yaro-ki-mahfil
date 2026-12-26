import 'package:flutter/material.dart';
import 'room_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCat = 0;
  final cats = ["All", "Music", "Chatting", "Gaming", "Singing"];

  final rooms = [
    {"name": "Yaro Wali Baat", "host": "love kush", "members": "12", "color": Colors.purple},
    {"name": "Mahfil Night", "host": "Ayesha", "members": "8", "color": Colors.pink},
    {"name": "Singing Room", "host": "Bilal", "members": "20", "color": Colors.orange},
    {"name": "Chai Pe Charcha", "host": "Noor", "members": "5", "color": Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("Yaro Ki Mahfil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white)), IconButton(onPressed: () {}, icon: const Icon(Icons.notifications, color: Colors.white))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome Yaar!", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text("Aaj kya karna hai? Live me jao ya Room me baitho.", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: cats.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => setState(() => selectedCat = i),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(color: selectedCat == i ? Colors.purple : Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Text(cats[i], style: TextStyle(color: selectedCat == i ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text("Popular Rooms", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const