import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});
  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  List<Map<String, dynamic>> families = [];
  int myCoins = 15000;
  String? joinedFamilyId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final listStr = p.getString('my_families');
    if (listStr != null) {
      final List decoded = jsonDecode(listStr) as List;
      families = decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
    }
    myCoins = p.getInt('coins') ?? 15000;
    joinedFamilyId = p.getString('joined_family');
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('my_families', jsonEncode(families));
    await p.setInt('coins', myCoins);
    if (joinedFamilyId != null) await p.setString('joined_family', joinedFamilyId!);
  }

  void openCreateForm() {
    final idCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final dobCtrl = TextEditingController();
    final roomCtrl = TextEditingController();
    final idNoCtrl = TextEditingController();
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (c) => Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20), child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Create Family", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close))]),
      const SizedBox(height: 6),
      Text("Coins: $myCoins  •  Family banane pe 50 Coin lagega", style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      _field(idCtrl, "ID", "Apni ID likho"),
      _field(nameCtrl, "Naam", "Apna Naam"),
      _field(dobCtrl, "Date of Birth", "DD / MM / YYYY"),
      _field(roomCtrl, "Room Name", "Room ka Naam"),
      _field(idNoCtrl, "ID No.", "ID Number"),
      const SizedBox(height: 16),
      Container(width: double.infinity, padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(12)), child: const Row(children: [Icon(Icons.monetization_on, color: Colors.orange), SizedBox(width: 8), Expanded(child: Text("Family banane pe 50 Coin lagega", style: TextStyle(fontWeight: FontWeight.bold)))])),
      const SizedBox(height: 16),
      SizedBox(width: double.infinity, height: 52, child: ElevatedButton(onPressed: () async {
        if (nameCtrl.text.isEmpty || roomCtrl.text.isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Naam aur Room Name bharo"))); return; }
        if (myCoins < 50) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coins kam hai! 50 Coin chahiye"))); return; }
        setState(() { myCoins -= 50; });
        final Map<String, dynamic> newFam = {"id": idCtrl.text.isEmpty ? "7767" : idCtrl.text, "name": nameCtrl.text, "dob": dobCtrl.text, "room": roomCtrl.text, "idNo": idNoCtrl.text, "members": 1, "joined": "12 May 2025", "plan": "Free"};
        setState(() { families.add(newFam); joinedFamilyId = newFam["id"].toString(); });
        await _save();
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(family: newFam, isMine: true)));
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Family ban gayi! 50 Coin kata")));
      }, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: const Text("50 Coin deke Family Banao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)))),
      const SizedBox(height: 20),
    ]))));
  }

  Widget _field(TextEditingController c, String label, String hint) {
    return Padding(padding: const EdgeInsets.only(bottom: 12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 6), TextField(controller: c, decoration: InputDecoration(hintText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))]));
  }

  void onJoin(Map<String, dynamic> fam) async {
    setState(() => joinedFamilyId = fam["id"].toString());
    await _save();
    Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(family: fam, isMine: false)));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${fam["name"]} join ho gayi - Free! Koi coin nahi laga")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: const Color(0xFFF8F0FF), appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Family", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: [Padding(padding: const EdgeInsets.only(right: 12), child: Center(child: Text("🪙 $myCoins", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text("Family", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text("Apni Family banao ya kisi aur ki Join karo", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 16),
        GestureDetector(onTap: openCreateForm, child: Container(width: double.infinity, padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)), child: const Row(children: [Icon(Icons.add_circle, color: Colors.white, size: 30), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("+ Create Family", style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)), Text("50 Coin lagega", style: TextStyle(color: Colors.white70))])), Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18)]))),
        const SizedBox(height: 20),
        const Text("Family List", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (families.isEmpty) Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: const Column(children: [Icon(Icons.groups, size: 40, color: Colors.purple), SizedBox(height: 8), Text("Abhi koi Family nahi hai", style: TextStyle(fontWeight: FontWeight.bold)), Text("Pehli Family tum banao ya Join karo", style: TextStyle(color: Colors.grey))])),
        ...families.map((f) {
          bool isJoined = joinedFamilyId == f["id"].toString();
          return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [
            CircleAvatar(radius: 26, backgroundColor: Colors.purple, child: Text(f["name"].toString().isEmpty ? "F" : f["name"].toString().substring(0, 1).toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(f["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text("ID: ${f["id"]} • Room: ${f["room"]} • ${f["members"]} Members", style: const TextStyle(color: Colors.grey, fontSize: 12))])),
            GestureDetector(onTap: () => onJoin(f), child: Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10), decoration: BoxDecoration(color: isJoined ? Colors.green : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(isJoined ? "Open" : "Join", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
          ]));
        }).toList(),
      ]),
    );
  }
}

class FamilyDetailPage extends StatelessWidget {
  final Map<String, dynamic> family;
  final bool isMine;
  const FamilyDetailPage({super.key, required this.family, required this.isMine});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: const Color(0xFFF8F0FF), appBar: AppBar(backgroundColor: Colors.purple, title: Text(family["name"].toString(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context))),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(isMine ? "Meri Family 👑" : family["name"].toString(), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)), child: const Text("Edit", style: TextStyle(color: Colors.white)))]),
          const SizedBox(height: 10),
          Text("Family ID ${family["id"]}", style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Members\n${family["members"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Joined\n${family["joined"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("Plan\n${family["plan"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
        ])),
        const SizedBox(height: 14),
        Row(children: [Expanded(child: _box("Family Chat", "Talk with everyone", Icons.chat)), const SizedBox(width: 12), Expanded(child: _box("Daily Tasks", "3 out of 5", Icons.task))]),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text("Moments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text("See All", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold))]),
        const SizedBox(height: 10),
        _moment("Sunday Picnic", "2d ago"), _moment("Birthday", "5d ago"),
        const SizedBox(height: 14),
        _rowItem(Icons.card_giftcard, "Family Rewards", "Earn points together"),
        _rowItem(Icons.calendar_today, "Family Calendar", "Upcoming events"),
        _rowItem(Icons.show_chart, "Family Activity", "See this week"),
      ]),
    );
  }
  static Widget _box(String t, String s, IconData i) => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(i, color: Colors.purple), const SizedBox(height: 8), Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: const TextStyle(color: Colors.grey))]));
  static Widget _moment(String t, String s) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const CircleAvatar(backgroundColor: Colors.orange, child: Icon(Icons.image, color: Colors.white)), const SizedBox(width: 10), Expanded(child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold))), Text(s, style: const TextStyle(color: Colors.grey))]));
  static Widget _rowItem(IconData i, String t, String s) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [Icon(i, color: Colors.purple), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: const TextStyle(color: Colors.grey))])), const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey)]));
}