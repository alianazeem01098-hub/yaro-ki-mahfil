import 'package:flutter/material.dart';

class RoomPage extends StatefulWidget {
  final String title;
  const RoomPage({super.key, required this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  final List<String> chats = ["Ayesha: Hi sab", "Bilal: Kya haal hai", "Noor: Maza aa raha hai"];
  final TextEditingController c = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: Text(widget.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: chats.length,
            itemBuilder: (_, i) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 16)),
                const SizedBox(width: 10),
                Expanded(child: Text(chats[i])),
              ]),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.white,
          child: Row(children: [
            Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: "Message likho", border: OutlineInputBorder()))),
            const SizedBox(width: 10),
            IconButton(
              onPressed: () {
                if (c.text.isNotEmpty) setState(() { chats.add("Me: ${c.text}"); c.clear(); });
              },
              icon: const Icon(Icons.send, color: Colors.purple),
            ),
          ]),
        ),
      ]),
    );
  }
}