import 'package:flutter/material.dart';
class MomentsPage extends StatelessWidget {
  const MomentsPage({super.key});
  @override Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Moments', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
      const Text('Yaro ki yaadein', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 16),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Row(children: [const CircleAvatar(radius: 24, child: Icon(Icons.person)), const SizedBox(width: 12), Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)), child: const Text('Share your moment...', style: TextStyle(color: Colors.grey)))), const SizedBox(width: 8), const CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.add, color: Colors.white))])),
      const SizedBox(height: 16),
      _post('Ayesha', 'Sunday Picnic was amazing! ❤️', '2h ago', '245', '32'),
      _post('Bilal', 'Old songs night in Mahfil Room 🎵', '5h ago', '189', '21'),
      _post('Noor', 'Yaro Wali Baat - Dil ki baat', '1d ago', '312', '45'),
    ]);
  }
  static Widget _post(String name, String text, String time, String likes, String comments) {
    return Container(margin: const EdgeInsets.only(bottom: 14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(time), trailing: const Icon(Icons.more_vert)),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text(text, style: const TextStyle(fontSize: 16))),
      const SizedBox(height: 12),
      Container(height: 180, margin: const EdgeInsets.symmetric(horizontal: 16), decoration: BoxDecoration(color: Colors.purple[100], borderRadius: BorderRadius.circular(16)), child: const Center(child: Icon(Icons.photo, size: 60, color: Colors.purple))),
      Padding(padding: const EdgeInsets.all(12), child: Row(children: [const Icon(Icons.favorite, color: Colors.red), const SizedBox(width: 4), Text(likes), const SizedBox(width: 16), const Icon(Icons.chat_bubble_outline), const SizedBox(width: 4), Text(comments), const Spacer(), const Icon(Icons.share), const SizedBox(width: 12), const Icon(Icons.bookmark_border)])),
    ]));
  }
}