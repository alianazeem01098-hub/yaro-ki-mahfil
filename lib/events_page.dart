import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});
  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  int coins = 100;
  int lastWin = 0;
  bool spinning = false;
  String result = "Spin karo, Coins jeeto";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    coins = int.tryParse(p.getString("my_coins") ?? "100") ?? 100;
    setState(() {});
  }

  Future<void> _spin() async {
    if (spinning) return;
    setState(() {
      spinning = true;
      result = "Ghoom raha hai...";
    });
    await Future.delayed(const Duration(seconds: 2));
    final win = [5, 10, 15, 20, 25, 30][Random().nextInt(6)];
    final p = await SharedPreferences.getInstance();
    coins = coins + win;
    lastWin = win;
    await p.setString("my_coins", coins.toString());
    setState(() {
      spinning = false;
      result = "Jeet gaye! +$win Coins";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("Mega Events", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2A1650),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFFD700)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text("$coins", style: const TextStyle(color: Color(0xFFFFD700), fontSize: 24, fontWeight: FontWeight.bold)),
                      const Text("Tumhare Coins", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                  Column(
                    children: [
                      Text("+$lastWin", style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      const Text("Last Win", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: _spin,
              child: Container(
                height: 180,
                width: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF2A1650),
                  border: Border.all(color: const Color(0xFFFFD700), width: 4),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.casino, size: 50, color: Color(0xFFFFD700)),
                      const SizedBox(height: 8),
                      Text(spinning ? "SPIN..." : "LUCKY SPIN", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(result, style: const TextStyle(color: Colors.white, fontSize: 16)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700), padding: const EdgeInsets.all(14)),
                onPressed: _spin,
                child: const Text("SPIN KARO", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}