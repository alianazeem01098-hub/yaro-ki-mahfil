import 'package:flutter/material.dart';

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});
  final List<Map<String, String>> families = const [
    {"name": "Yaro Ki Mahfil", "members": "12 Members", "plan": "Family Plan"},
    {"name": "Dost Family", "members": "8 Members", "plan": "Free Plan"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Family", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: families.length,
        itemBuilder: (_, i) {
          final fam = families[i];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(fam: fam))),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                const CircleAvatar(radius: 28, backgroundColor: Colors.purple, child: Icon(Icons.groups, color: Colors.white)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(fam["name"]!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(fam["members"]!, style: const TextStyle(color: Colors.grey)),
                  Text(fam["plan"]!, style: const TextStyle(color: Colors.purple)),
                ])),
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ]),
            ),
          );
        },
      ),
    );
  }
}

class FamilyDetailPage extends StatelessWidget {
  final Map<String, String> fam;
  const FamilyDetailPage({super.key, required this.fam});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: Text(fam["name"]!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(fam["name"]!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(fam["members"]!, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          Text(fam["plan"]!, style: const TextStyle(color: Colors.purple)),
          const SizedBox(height: 20),
          const Text("Members", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text("Ayesha")),
          const ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text("Bilal")),
          const ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text("Noor")),
        ]),
      ),
    );
  }
}