import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_design.dart';
import 'family_detail_page.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});
  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  int _coins = 100;
  List<String> _families = ['Meri Family'];
  String? _createdFamily;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _coins = prefs.getInt('coins') ?? 100;
      _families = prefs.getStringList('families') ?? ['Meri Family'];
      _createdFamily = prefs.getString('createdFamily');
    });
  }

  Future<void> _saveCoins() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('coins', _coins);
    await prefs.setStringList('families', _families);
    if (_createdFamily != null) await prefs.setString('createdFamily', _createdFamily!);
  }

  void _addCoins(int v) {
    setState(() => _coins += v);
    _saveCoins();
  }

  void _createFamily() {
    TextEditingController nameC = TextEditingController();
    TextEditingController idC = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Family Banao'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Coins: $_coins (50 Coin lagenge)', style: const TextStyle(fontWeight: FontWeight.bold)),
            TextField(controller: nameC, decoration: const InputDecoration(labelText: 'Family Name')),
            TextField(controller: idC, decoration: const InputDecoration(labelText: 'Family ID')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (nameC.text.isEmpty) return;
              if (_coins < 50) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coin kam hai!')));
                return;
              }
              setState(() {
                _coins -= 50;
                _families.add(nameC.text);
                _createdFamily = nameC.text;
              });
              _saveCoins();
              Navigator.pop(context);
            },
            child: const Text('Banao'),
          ),
        ],
      ),
    );
  }

  void _joinFamily() {
    TextEditingController idC = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Family Join Karo'),
        content: TextField(controller: idC, decoration: const InputDecoration(labelText: 'Family ID')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (idC.text.isEmpty) return;
              setState(() => _families.add('Family ${idC.text}'));
              _saveCoins();
              Navigator.pop(context);
            },
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(
        backgroundColor: AppDesign.bg,
        title: const Text('Family', style: TextStyle(color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppDesign.gold, borderRadius: BorderRadius.circular(20)),
              child: Row(children: [const Icon(Icons.monetization_on, size: 18), Text(' $_coins', style: const TextStyle(fontWeight: FontWeight.bold))]),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppDesign.pink), onPressed: _createFamily, child: const Text('Family Banao (50 Coin)', style: TextStyle(color: Colors.white)))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white), onPressed: _joinFamily, child: const Text('Family Join Karo', style: TextStyle(color: Colors.black)))),
            ],
          ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () => _addCoins(20), child: const Text('Free Coin Lo +20')),
          const SizedBox(height: 16),
          Text('Meri Families', style: AppDesign.title(18)),
          const SizedBox(height: 10),
          ..._families.map((f) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  tileColor: Colors.white12,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  leading: const CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.group, color: Colors.white)),
                  title: Text(f, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(_createdFamily == f ? 'Owner • Meri Family' : 'Member', style: AppDesign.small(12)),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(name: f))),
                ),
              )),
        ],
      ),
    );
  }
}