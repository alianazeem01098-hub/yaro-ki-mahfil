import 'package:flutter/material.dart';
import 'app_design.dart';

class RoomPage extends StatelessWidget {
  final String title;
  const RoomPage({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: Text(title, style: const TextStyle(color: Colors.white))),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: 8,
              itemBuilder: (context, i) {
                return Column(
                  children: [
                    CircleAvatar(radius: 28, backgroundColor: Colors.pink.shade200, child: Text('Y${i + 1}', style: const TextStyle(color: Colors.white))),
                    const SizedBox(height: 4),
                    Text('Yaar ${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.mic, color: Colors.white)),
                CircleAvatar(backgroundColor: Colors.pink, radius: 30, child: Icon(Icons.call_end, color: Colors.white)),
                CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.chat, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}