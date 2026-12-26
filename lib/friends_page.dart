import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});
  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  String query = "";
  List<String> myFriends = [];
  List<String> allUsers = ["Ayesha", "Bilal", "Noor", "Ali", "Sara", "Rahul", "Priya", "Arjun", "Zoya", "Khan"];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    myFriends = p.getStringList("my_friends") ?? [];
    setState(() {});
  }

  Future<void> _toggle(String name) async {
    final p = await SharedPreferences.getInstance();
    if (myFriends.contains(name)) {
      myFriends.remove(name);
    } else {
      myFriends.add(name);
    }
    await p.setStringList("my_friends", myFriends);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    List<String> filtered = [];
    for (var u in allUsers) {
      if (u.toLowerCase().contains(query.toLowerCase())) {
        filtered.add(u);
      }
    }
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("Search Friends", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (v) {
                query = v;
                setState(() {});
              },
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "Naam se dhoondho",
                hintStyle: TextStyle(color: Colors.white54),
                prefixIcon: Icon(Icons.search, color: Color(0xFFFFD700)),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Text("Mere Friends: ${myFriends.length}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            for (var u in filtered) _friendCard(u),
          ],
        ),
      ),
    );
  }

  Widget _friendCard(String u) {
    bool added = myFriends.contains(u);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          const CircleAvatar(child: Icon(Icons.person)),
          const SizedBox(width: 12),
          Expanded(child: Text(u, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: added ? Colors.grey : const Color(0xFFFFD700)),
            onPressed: () {
              _toggle(u);
            },
            child: Text(added ? "Added" : "Add", style: const TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}