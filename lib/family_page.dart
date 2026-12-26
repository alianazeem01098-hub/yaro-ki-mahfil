import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});
  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  List<Map<String, dynamic>> families = [];
  int myCoins = 15000;
  String joinedFamilyId = "";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final listStr = p.getString('my_families');
    if (listStr != null) {
      families = (jsonDecode(listStr) as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();
    }
    myCoins = p.getInt('coins') ?? 15000;
    joinedFamilyId = p.getString('joinedFamilyId') ?? "";
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('my_families', jsonEncode(families));
    await p.setInt('coins', myCoins);
    await p.setString('joinedFamilyId', joinedFamilyId);
  }

  void _openCreate() {
    final nameCtrl = TextEditingController();
    final dobCtrl = TextEditingController();
    final roomCtrl = TextEditingController();
    final idCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [const Text("Create Family", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const Spacer(), GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close))]),
                const SizedBox(height: 6),
                Row(children: [const Icon(Icons.monetization_on, color: Colors.orange), Text(" Coins: $myCoins", style: const TextStyle(fontWeight: FontWeight.bold)), const Text(" • Family banane pe 50 Coin lagega", style: TextStyle(fontWeight: FontWeight.bold))]),
                const SizedBox(height: 16),
                _field("Apna Naam", "Naam", nameCtrl),
                _field("Date of Birth", "DD / MM / YYYY", dobCtrl),
                _field("Room Name", "Room ka Naam", roomCtrl),
                _field("ID No.", "ID", idCtrl),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: () async {
                      if (nameCtrl.text.isEmpty || roomCtrl.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Naam aur Room Name bharo")));
                        return;
                      }
                      if (myCoins < 50) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coins kam hai! 50 Coin chahiye")));
                        return;
                      }
                      final newFam = {"id": idCtrl.text.isEmpty ? DateTime.now().millisecondsSinceEpoch.toString() : idCtrl.text, "name": nameCtrl.text, "room": roomCtrl.text, "members": 1, "tasks": [], "moments": [], "dp": "", "plan": "", "joined": ""};
                      setState(() { myCoins -= 50; families.add(newFam); });
                      await _save();
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(family: newFam, isMine: true, onUpdate: (updated) async { final idx = families.indexWhere((e) => e["id"].toString() == updated["id"].toString()); if (idx != -1) families[idx] = updated; await _save(); setState(() {}); })));
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Family ban gayi! 50 Coin kata")));
                    },
                    child: const Text("50 Coin deke Family Banao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _field(String label, String hint, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(label, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 6), TextField(controller: c, decoration: InputDecoration(hintText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))],
      ),
    );
  }

  void _openJoin(Map<String, dynamic> fam) async {
    setState(() { joinedFamilyId = fam["id"].toString(); });
    await _save();
    Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(family: fam, isMine: false, onUpdate: (updated) async { final idx = families.indexWhere((e) => e["id"].toString() == updated["id"].toString()); if (idx != -1) families[idx] = updated; await _save(); setState(() {}); })));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Family", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: [Padding(padding: const EdgeInsets.all(10), child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Row(children: [const Icon(Icons.monetization_on, color: Colors.orange, size: 18), Text(" $myCoins", style: const TextStyle(fontWeight: FontWeight.bold))])))]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GestureDetector(
            onTap: _openCreate,
            child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [const Icon(Icons.groups, size: 40, color: Colors.purple), const SizedBox(width: 12), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Create Family", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)), Text("50 Coin lagega", style: TextStyle(color: Colors.grey))])), const Icon(Icons.arrow_forward_ios, size: 16)])),
          ),
          const SizedBox(height: 16),
          const Text("Family List", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          if (families.isEmpty) Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: const Column(children: [Icon(Icons.groups, size: 40, color: Colors.grey), Text("Abhi koi Family nahi hai", style: TextStyle(fontWeight: FontWeight.bold)), Text("Pehli Family tum banao ya Join karo", style: TextStyle(color: Colors.grey))])),
          ...families.map((fam) {
            bool isJoined = joinedFamilyId == fam["id"].toString();
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                CircleAvatar(radius: 26, backgroundColor: Colors.purple, child: Text((fam["name"] ?? "F").toString().isNotEmpty ? (fam["name"] as String)[0].toUpperCase() : "F", style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(fam["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text("Room: ${fam["room"]} • ${fam["members"]} Members", style: const TextStyle(color: Colors.grey))])),
                ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: isJoined ? Colors.green : Colors.purple), onPressed: () => _openJoin(fam), child: Text(isJoined ? "Open" : "Join", style: const TextStyle(color: Colors.white))),
              ]),
            );
          }),
        ],
      ),
    );
  }
}

class FamilyDetailPage extends StatefulWidget {
  final Map<String, dynamic> family;
  final bool isMine;
  final Function(Map<String, dynamic>) onUpdate;
  const FamilyDetailPage({super.key, required this.family, required this.isMine, required this.onUpdate});
  @override
  State<FamilyDetailPage> createState() => _FamilyDetailPageState();
}

class _FamilyDetailPageState extends State<FamilyDetailPage> {
  late Map<String, dynamic> fam;
  @override
  void initState() {
    super.initState();
    fam = widget.family;
  }

  void _update() { widget.onUpdate(fam); setState(() {}); }

  Future<void> _pickDp() async {
    final picker = ImagePicker();
    final img = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    setState(() => fam["dp"] = img.path);
    _update();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("DP lag gayi - ab chat me dikhegi")));
  }

  void _editName() {
    final c = TextEditingController(text: fam["name"].toString());
    showDialog(context: context, builder: (_) => AlertDialog(title: const Text("Family ka Naam"), content: TextField(controller: c), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")), ElevatedButton(onPressed: () { if (c.text.isNotEmpty) fam["name"] = c.text; _update(); Navigator.pop(context); }, child: const Text("Save"))]));
  }

  void _addMoment() async {
    final titleCtrl = TextEditingController();
    String imgPath = "";
    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(builder: (ctx, setD) {
        return AlertDialog(
          title: const Text("Apna Moment Post Karo"),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              GestureDetector(onTap: () async { final picker = ImagePicker(); final img = await picker.pickImage(source: ImageSource.gallery); if (img != null) setD(() => imgPath = img.path); }, child: Container(width: double.infinity, height: 130, decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)), child: imgPath.isEmpty ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo, color: Colors.purple, size: 30), Text("Photo Chuno - Gallery se")]) : ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(imgPath), fit: BoxFit.cover, width: double.infinity)))),
              const SizedBox(height: 12),
              TextField(controller: titleCtrl, decoration: const InputDecoration(hintText: "Kuch bhi likho - apna moment", border: OutlineInputBorder())),
            ]),
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")), ElevatedButton(onPressed: () { if (titleCtrl.text.isNotEmpty || imgPath.isNotEmpty) { List m = List.from(fam["moments"] ?? []); m.insert(0, {"title": titleCtrl.text.isEmpty ? "Mera Moment" : titleCtrl.text, "image": imgPath, "likes": 0, "liked": false, "boosted": false, "comments": []}); fam["moments"] = m; _update(); Navigator.pop(context); } }, child: const Text("Post Karo"))],
        );
      }),
    );
  }

  void _openComments(int idx) {
    final c = TextEditingController();
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (ctx) {
      return Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom), child: Container(height: 420, padding: const EdgeInsets.all(16), child: Column(children: [const Text("Comments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Expanded(child: (fam["moments"][idx]["comments"] as List).isEmpty ? const Center(child: Text("Abhi koi comment nahi hai")) : ListView.builder(itemCount: (fam["moments"][idx]["comments"] as List).length, itemBuilder: (_, i) => ListTile(leading: const CircleAvatar(child: Icon(Icons.person, size: 16)), title: Text((fam["moments"][idx]["comments"] as List)[i].toString())))), Row(children: [Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: "Comment likho..."))), IconButton(icon: const Icon(Icons.send, color: Colors.purple), onPressed: () { if (c.text.isNotEmpty) { (fam["moments"][idx]["comments"] as List).add(c.text); _update(); Navigator.pop(context); } })])]))));
    });
  }

  void _openTasks() async {
    List current = List.from(fam["tasks"] ?? []);
    List<bool> initialTasks = [];
    if (current.isEmpty) { initialTasks = List.generate(6, (_) => false); } else { initialTasks = current.map((e) => e == true).toList(); while (initialTasks.length < 6) { initialTasks.add(false); } }
    final res = await Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyTasksPage(tasksDone: initialTasks)));
    if (res != null) { fam["tasks"] = res; _update(); }
  }

  @override
  Widget build(BuildContext context) {
    String dp = fam["dp"] ?? "";
    List moments = fam["moments"] ?? [];
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(backgroundColor: Colors.purple, title: Text(fam["name"].toString(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)), child: Row(children: [GestureDetector(onTap: _pickDp, child: Stack(children: [CircleAvatar(radius: 32, backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null, backgroundColor: Colors.white, child: dp.isEmpty ? const Icon(Icons.groups, color: Colors.purple) : null), const Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 10, backgroundColor: Colors.orange, child: Icon(Icons.edit, size: 12, color: Colors.white)))])), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Expanded(child: Text(fam["name"].toString(), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))), GestureDetector(onTap: _editName, child: const Row(children: [Icon(Icons.edit, size: 14, color: Colors.white), Text(" Edit", style: TextStyle(color: Colors.white))]))]), const SizedBox(height: 2), Text("Family ID: ${fam["id"]}", style: const TextStyle(color: Colors.white70)), const SizedBox(height: 8), Row(children: [Expanded(child: Column(children: [Text("${fam["members"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), const Text("Members", style: TextStyle(color: Colors.white70, fontSize: 12))])), Expanded(child: Column(children: [Text("${fam["joined"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), const Text("Joined", style: TextStyle(color: Colors.white70, fontSize: 12))])), Expanded(child: Column(children: [Text(fam["plan"].toString(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), const Text("Plan", style: TextStyle(color: Colors.white70, fontSize: 12))]))])]))])),
          const SizedBox(height: 16),
          Row(children: [_box("Family Chat", Icons.chat, () { Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyChatPage(familyId: fam["id"].toString(), familyName: fam["name"].toString(), familyDp: fam["dp"] ?? ""))); }), const SizedBox(width: 12), _box("Daily Tasks", Icons.checklist, _openTasks)]),
          const SizedBox(height: 16),
          Row(children: [const Text("Moments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const Spacer(), GestureDetector(onTap: _addMoment, child: const Text("See All", style: TextStyle(color: Colors.purple)))])
        ],
      ),
    );
  }

  Widget _box(String t, IconData icon, VoidCallback onTap) {
    return Expanded(child: GestureDetector(onTap: onTap, child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Column(children: [Icon(icon, color: Colors.purple), const SizedBox(height: 6), Text(t, style: const TextStyle(fontWeight: FontWeight.bold))]))));
  }
}

class FamilyChatPage extends StatefulWidget {
  final String familyId; final String familyName; final String familyDp;
  const FamilyChatPage({super.key, required this.familyId, required this.familyName, required this.family