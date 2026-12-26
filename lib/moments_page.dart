import 'package:flutter/material.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  final List<String> moments = ["Aaj ki mahfil mast thi", "Family ke saath maza aaya", "Live me bahut maza aaya"];

  void _addMoment() {
    final c = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Naya Moment"),
        content: TextField(controller: c, decoration: const InputDecoration(hintText: "Kuch likho")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (c.text.isNotEmpty) setState(() => moments.insert(0, c.text));
              Navigator.pop(context);
            },
            child: const Text("Post"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Moments", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: moments.length,
        itemBuilder: (_, i) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 10), Text("love kush", style: TextStyle(fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            Text(moments[i]),
            const SizedBox(height: 10),
            const Row(children: [Icon(Icons.favorite, color: Colors.red, size: 20), SizedBox(width: 6), Text("12"), SizedBox(width: 16), Icon(Icons.comment, size: 20), SizedBox(width: 6), Text("3")]),
          ]),
        ),
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.purple, onPressed: _addMoment, child: const Icon(Icons.add, color: Colors.white)),
    );
  }
}