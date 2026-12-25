import 'package:flutter/material.dart';
import 'home_page.dart';
import 'family_page.dart';
import 'room_page.dart';
void main() { runApp(const MyApp()); }
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(scaffoldBackgroundColor: const Color(0xFF2A1052)), home: const MainScreen());
  }
}
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int index = 0;
  @override Widget build(BuildContext context) {
    List<Widget> pages = [
      const HomePage(),
      const FamilyPage(),
      const Center(child: Text('Live - Jaldi aa raha hai', style: TextStyle(color: Colors.white, fontSize: 20))),
      const Center(child: Text('Moments - Jaldi aa raha hai', style: TextStyle(color: Colors.white, fontSize: 20))),
      const Center(child: Text('Me - Jaldi aa raha hai', style: TextStyle(color: Colors.white, fontSize: 20))),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFF2A1052),
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: BottomNavigationBar(currentIndex: index, onTap: (i) => setState(() => index = i), type: BottomNavigationBarType.fixed, backgroundColor: Colors.white, selectedItemColor: Colors.purple, unselectedItemColor: Colors.grey, items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.family_restroom), label: 'Family'),
        BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'Live'),
        BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'Moments'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Me'),
      ]),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.pink, onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const RoomPage(title: 'Mahfil Room'))); }, child: const Icon(Icons.mic, color: Colors.white)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}