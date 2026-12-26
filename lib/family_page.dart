import 'package:flutter/material.dart';
import 'app_design.dart';
import 'family_detail_page.dart';

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Family', style: TextStyle(color: Colors.white))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            tileColor: AppDesign.card,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            leading: const CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.group, color: Colors.white)),
            title: const Text('Meri Family', style: TextStyle(color: Colors.white)),
            subtitle: const Text('12 Members', style: AppDesign.sub),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FamilyDetailPage(name: 'Meri Family'))),
          ),
        ],
      ),
    );
  }
}