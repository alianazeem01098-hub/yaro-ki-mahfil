import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_design.dart';

class MePage extends StatefulWidget {
  const MePage({super.key});
  @override
  State<MePage> createState() => _MePageState();
}

class _MePageState extends State<MePage> {
  String _name = 'Yaar';
  int _coins = 100;
  String _level = 'Level 5';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('userName') ?? 'Yaar';
      _coins = prefs.getInt('coins') ?? 100;
    });
  }

  Future<void> _saveName(String v) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', v);
  }

  void _editName() {
    TextEditingController c = TextEditingController(text: _name);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Naam Badlo'),
        content: TextField(controller: c),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              setState(() => _name = c.text);
              _saveName(c.text);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Me', style: TextStyle(color: Colors.white))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppDesign.pink, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                const CircleAvatar(radius: 32, backgroundColor: Colors.white, child: Icon(Icons.person, size: 40, color: Colors.pink)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_name, style: AppDesign.title(22)),
                      Text(_level, style: AppDesign.small(14)),
                      const SizedBox(height: 4),
                      Text('Coins: $_coins', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                IconButton(onPressed: _editName, icon: const Icon(Icons.edit, color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ListTile(tileColor: Colors.white12, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.monetization_on, color: Colors.amber), title: const Text('Mere Coins', style: TextStyle(color: Colors.white)), trailing: Text('$_coins', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          const SizedBox(height: 10),
          ListTile(tileColor: Colors.white12, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.group, color: Colors.white), title: const Text('Meri Family', style: TextStyle(color: Colors.white)), trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white)),
          const SizedBox(height: 10),
          ListTile(tileColor: Colors.white12, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.settings, color: Colors.white), title: const Text('Settings', style: TextStyle(color: Colors.white)), trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white)),
          const SizedBox(height: 10),
          ListTile(tileColor: Colors.white12, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), leading: const Icon(Icons.logout, color: Colors.red), title: const Text('Logout', style: TextStyle(color: Colors.white))),
        ],
      ),
    );
  }
}