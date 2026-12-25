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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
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
          Expanded(
            child: Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Koi Room nahi hai', style: AppDesign.title(20)),
                const SizedBox(height: 8),
                Text('Room banao', style: AppDesign.small(14)),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppDesign.pink),
                  onPressed: () {},
                  child: const Text('Room Banao'),
                ),
              ]),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: const Color(0xFF1E0838),
            child: const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              Icon(Icons.home, color: Colors.pink),
              Icon(Icons.meeting_room, color: Colors.white70),
              Icon(Icons.family_restroom, color: Colors.white70),
              Icon(Icons.photo, color: Colors.white70),
              Icon(Icons.person, color: Colors.white70),
            ]),
          ),
        ]),
      ),
    );
  }
}