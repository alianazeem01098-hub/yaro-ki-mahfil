import 'package:flutter/material.dart';
import 'app_design.dart';

class RoomPage extends StatefulWidget {
  final String title;
  const RoomPage({super.key, required this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  bool _micOn = false;
  List<String> speakers = ['Host Yaar', 'Yaar 2', 'Yaar 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: Text(widget.title, style: const TextStyle(color: Colors.white))),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: speakers.length + 3,
              itemBuilder: (context, i) {
                if (i < speakers.length) {
                  return Container(
                    decoration: AppDesign.darkCard(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.person, color: Colors.white)),
                        const SizedBox(height: 6),
                        Text(speakers[i], style: const TextStyle(color: Colors.white, fontSize: 12)),
                        const Icon(Icons.mic, size: 16, color: Colors.green),
                      ],
                    ),
                  );
                }
                return Container(
                  decoration: AppDesign.darkCard(),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Icon(Icons.add, color: Colors.white54), Text('Khali Seat', style: TextStyle(color: Colors.white54, fontSize: 12))],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.black26,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  heroTag: 'mic',
                  backgroundColor: _micOn ? AppDesign.pink : Colors.white24,
                  onPressed: () => setState(() => _micOn = !_micOn),
                  child: Icon(_micOn ? Icons.mic : Icons.mic_off, color: Colors.white),
                ),
                FloatingActionButton(
                  heroTag: 'chat',
                  backgroundColor: Colors.white24,
                  onPressed: () {},
                  child: const Icon(Icons.chat, color: Colors.white),
                ),
                FloatingActionButton(
                  heroTag: 'gift',
                  backgroundColor: AppDesign.gold,
                  onPressed: () {},
                  child: const Icon(Icons.card_giftcard, color: Colors.white),
                ),
                FloatingActionButton(
                  heroTag: 'leave',
                  backgroundColor: Colors.red,
                  onPressed: () => Navigator.pop(context),
                  child: const Icon(Icons.call_end, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}