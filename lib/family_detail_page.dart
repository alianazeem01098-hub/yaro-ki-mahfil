import 'package:flutter/material.dart';
import 'app_design.dart';
import 'user_data.dart';

class FamilyDetailPage extends StatefulWidget {
  final String name;
  const FamilyDetailPage({super.key, required this.name});
  @override
  State<FamilyDetailPage> createState() => _FamilyDetailPageState();
}

class _FamilyDetailPageState extends State<FamilyDetailPage> {
  // FIX - Pehla Member TU hai - isliye teri Profile wali DP yahan aayegi
  List<String> members = [UserData.name.value, 'Yaar 1', 'Yaar 2', 'Yaar 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: Text(widget.name, style: const TextStyle(color: Colors.white))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppDesign.pink, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name, style: AppDesign.title(22)),
                const SizedBox(height: 4),
                Text('${members.length} Members • Level 5', style: AppDesign.small(14)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Members', style: AppDesign.title(18)),
          const SizedBox(height: 10),
          ...members.map((m) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              tileColor: Colors.white12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              // FIX - Agar Member TU hai to teri Profile DP, nahi to pehla letter
              leading: m == UserData.name.value
                  ? UserDP(size: 40)
                  : CircleAvatar(backgroundColor: Colors.pink.shade200, child: Text(m[0], style: const TextStyle(color: Colors.white))),
              title: Text(m, style: const TextStyle(color: Colors.white)),
              subtitle: Text(m == UserData.name.value ? 'Tu • Owner' : 'Online', style: AppDesign.small(12)),
              trailing: const Icon(Icons.star, color: Colors.amber),
            ),
          )),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppDesign.pink),
            onPressed: () {},
            child: const Text('Invite Karo', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}