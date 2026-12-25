import 'package:flutter/material.dart';
import 'family_detail_page.dart';
class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});
  final families = const [
    {'t':'Meri Family','s':'Ghar walo ki apni mahfil','n':'2.1k','m':'12'},
    {'t':'Yaarana Group','s':'School wale yaar','n':'1.4k','m':'8'},
    {'t':'Dil Wale','s':'Dil se dil tak','n':'986','m':'6'},
    {'t':'Music Family','s':'Gaane aur yaadein','n':'1.8k','m':'15'},
  ];
  @override Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Family', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
      const Text('Apni family, apni mahfil', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 12),
      TextField(decoration: InputDecoration(hintText: 'Search family...', hintStyle: const TextStyle(color: Colors.white54), prefixIcon: const Icon(Icons.search, color: Colors.white54), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
      const SizedBox(height: 16),
      Row(children: [const Text('My Families', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)), const Spacer(), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.pink), onPressed: () {}, child: const Text('+ Create Family'))]),
      const SizedBox(height: 12),
      ...families.map((f) => Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [Container(width: 80, height: 80, decoration: BoxDecoration(color: Colors.pink[100], borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.family_restroom, size: 40, color: Colors.pink)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(f['t']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)), Text(f['s']!, style: const TextStyle(color: Colors.black54)), const SizedBox(height: 6), Text('${f['m']} members • ${f['n']} coins', style: const TextStyle(color: Colors.black54))])), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(name: f['t']!))); }, child: const Text('Enter'))]))),
    ]);
  }
}