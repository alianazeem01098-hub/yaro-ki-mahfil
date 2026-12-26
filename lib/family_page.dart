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
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Create Family", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
                  ],
                ),
                const SizedBox(height: 6),
                Text("Coins: $myCoins  •  Family banane pe 50 Coin lagega", style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _field(idCtrl, "ID", "Apni ID likho"),
                _field(nameCtrl, "Naam", "Apna Naam"),
                _field(dobCtrl, "Date of Birth", "DD / MM / YYYY"),
                _field(roomCtrl, "Room Name", "Room ka Naam"),
                _field(idNoCtrl, "ID No.", "ID Number"),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(12)),
                  child: const Row(children: [Icon(Icons.monetization_on, color: Colors.orange), SizedBox(width: 8), Expanded(child: Text("Family banane pe 50 Coin lagega", style: TextStyle(fontWeight: FontWeight.bold)))]),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (nameCtrl.text.isEmpty || roomCtrl.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Naam aur Room Name bharo")));
                        return;
                      }
                      if (myCoins < 50) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coins kam hai! 50 Coin chahiye")));
                        return;
                      }
                      setState(() { myCoins -= 50; });
                      final Map<String, dynamic> newFam = {
                        "id": idCtrl.text.isEmpty ? "7767" : idCtrl.text,
                        "name": nameCtrl.text,
                        "dob": dobCtrl.text,
                        "room": roomCtrl.text,
                        "idNo": idNoCtrl.text,
                        "members": 1,
                        "joined": "12 May 2025",
                        "plan": "Free",
                        "dp": "👨‍👩‍👧‍👦",
                        "tasks": [],
                        "moments": []
                      };
                      setState(() {
                        families.add(newFam);
                        joinedFamilyId = newFam["id"].toString();
                      });
                      await _save();
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(
                        family: newFam,
                        isMine: true,
                        onUpdate: (updated) async {
                          setState(() {
                            int idx = families.indexWhere((e) => e["id"].toString() == updated["id"].toString());
                            if (idx != -1) families[idx] = updated;
                          });
                          await _save();
                        },
                      )));
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Family ban gayi! 50 Coin kata")));
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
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

  Widget _field(TextEditingController c, String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          TextField(controller: c, decoration: InputDecoration(hintText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
        ],
      ),
    );
  }

  void onJoin(Map<String, dynamic> fam) async {
    setState(() => joinedFamilyId = fam["id"].toString());
    await _save();
    Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyDetailPage(
      family: fam,
      isMine: false,
      onUpdate: (updated) async {
        setState(() {
          int idx = families.indexWhere((e) => e["id"].toString() == updated["id"].toString());
          if (idx != -1) families[idx] = updated;
        });
        await _save();
      },
    )));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${fam["name"]} join ho gayi - Free! Koi coin nahi laga")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F0FF),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("Family", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12), child: Center(child: Text("🪙 $myCoins", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Family", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text("Apni Family banao ya kisi aur ki Join karo", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: openCreateForm,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
              child: const Row(children: [
                Icon(Icons.add_circle, color: Colors.white, size: 30),
                SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("+ Create Family", style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)), Text("50 Coin lagega", style: TextStyle(color: Colors.white70))])),
                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
              ]),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Family List", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          if (families.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: const Column(children: [Icon(Icons.groups, size: 40, color: Colors.purple), SizedBox(height: 8), Text("Abhi koi Family nahi hai", style: TextStyle(fontWeight: FontWeight.bold)), Text("Pehli Family tum banao ya Join karo", style: TextStyle(color: Colors.grey))]),
            ),
          ...families.map((f) {
            bool isJoined = joinedFamilyId == f["id"].toString();
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                CircleAvatar(radius: 26, backgroundColor: Colors.purple, child: Text((f["dp"] ?? "👪").toString(), style: const TextStyle(fontSize: 22))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(f["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text("ID: ${f["id"]} • Room: ${f["room"]} • ${f["members"]} Members", style: const TextStyle(color: Colors.grey, fontSize: 12))])),
                GestureDetector(
                  onTap: () => onJoin(f),
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10), decoration: BoxDecoration(color: isJoined ? Colors.green : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(isJoined ? "Open" : "Join", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                ),
              ]),
            );
          }).toList(),
        ],
      ),
    );
  }
}

class FamilyDetailPage extends StatefulWidget {
  final Map<String, dynamic> family;
  final bool isMine;
  final Function(Map<String, dynamic>)? onUpdate;
  const FamilyDetailPage({super.key, required this.family, required this.isMine, this.onUpdate});
  @override
  State<FamilyDetailPage> createState() => _FamilyDetailPageState();
}

class _FamilyDetailPageState extends State<FamilyDetailPage> {
  late Map<String, dynamic> fam;

  @override
  void initState() {
    super.initState();
    fam = Map<String, dynamic>.from(widget.family);
    fam["tasks"] ??= [];
    fam["moments"] ??= [];
    fam["dp"] ??= "👨‍👩‍👧‍👦";
  }

  void _update() {
    widget.onUpdate?.call(fam);
    setState(() {});
  }

  void _pickDP() {
    final List<String> dps = ["👨‍👩‍👧‍👦", "👪", "❤️", "🏠", "🌟", "👑", "😍", "🎉", "🙏", "💪", "🦁", "🌸"];
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Family DP Chuno"),
        content: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: dps.map((e) {
            return GestureDetector(
              onTap: () {
                fam["dp"] = e;
                _update();
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Family DP lag gayi!")));
              },
              child: CircleAvatar(radius: 26, backgroundColor: Colors.purple.shade50, child: Text(e, style: const TextStyle(fontSize: 26))),
            );
          }).toList(),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Band Karo"))],
      ),
    );
  }

  void _editName() {
    final c = TextEditingController(text: fam["name"].toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Family Naam Badlo"),
        content: TextField(controller: c, decoration: const InputDecoration(hintText: "Naya Naam likho")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (c.text.isNotEmpty) {
                fam["name"] = c.text;
                _update();
              }
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _addMoment() {
    final c = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Naya Moment"),
        content: TextField(controller: c, decoration: const InputDecoration(hintText: "Moment ka naam likho - jaise Picnic")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (c.text.isNotEmpty) {
                List m = List.from(fam["moments"] ?? []);
                m.add({"title": c.text, "time": "Abhi"});
                fam["moments"] = m;
                _update();
              }
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  int get doneTasks {
    List t = fam["tasks"] as List;
    return t.where((e) => e == true).length;
  }

  void _openTasks() async {
    List<bool> initialTasks = [];
    List current = fam["tasks"] as List;
    if (current.isEmpty) {
      initialTasks = List.generate(7, (_) => false);
    } else {
      initialTasks = current.map((e) => e == true).toList();
    }
    final res = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FamilyTasksPage(tasksDone: initialTasks)),
    );
    if (res != null) {
      fam["tasks"] = res;
      _update();
    }
  }

  @override
  Widget build(BuildContext context) {
    List moments = fam["moments"] ?? [];
    return Scaffold(
      backgroundColor: const Color(0xFFF8F0FF),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(fam["name"].toString(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(18)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: _pickDP,
                      child: Stack(
                        children: [
                          CircleAvatar(radius: 32, backgroundColor: Colors.white, child: Text((fam["dp"] ?? "👨‍👩‍👧‍👦").toString(), style: const TextStyle(fontSize: 30))),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle), child: const Icon(Icons.camera_alt, size: 14, color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(fam["name"].toString(), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 2),
                          Text("Family ID ${fam["id"]}", style: const TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _editName,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                        child: const Row(
                          children: [
                            Icon(Icons.edit, size: 14, color: Colors.white),
                            SizedBox(width: 4),
                            Text("Edit", style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Members\n${fam["members"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text("Joined\n${fam["joined"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text("Plan\n${fam["plan"]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyChatPage(familyId: fam["id"].toString(), familyName: fam["name"].toString()))),
                  child: _box("Family Chat", "Talk with everyone", Icons.chat),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: _openTasks,
                  child: _box("Daily Tasks", "$doneTasks out of 7", Icons.task),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Moments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              GestureDetector(onTap: _addMoment, child: const Text("See All", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: _addMoment,
                child: Column(
                  children: [
                    Container(width: 64, height: 64, decoration: BoxDecoration(border: Border.all(color: Colors.purple), borderRadius: BorderRadius.circular(32)), child: const Icon(Icons.add, color: Colors.purple, size: 30)),
                    const SizedBox(height: 6),
                    const Text("Add"),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: moments.isEmpty
                    ? const Text("Abhi koi Moment nahi hai. + Add dabake apna Moment daalo.", style: TextStyle(color: Colors.grey))
                    : Column(
                        children: moments.map((m) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                            child: Row(children: [const CircleAvatar(backgroundColor: Colors.orange, child: Icon(Icons.image, color: Colors.white)), const SizedBox(width: 10), Expanded(child: Text(m["title"].toString(), style: const TextStyle(fontWeight: FontWeight.bold))), Text(m["time"].toString(), style: const TextStyle(color: Colors.grey))]),
                          );
                        }).toList(),
                      ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _rowItem(Icons.card_giftcard, "Family Rewards", "Earn points together"),
          _rowItem(Icons.calendar_today, "Family Calendar", "Upcoming events"),
          _rowItem(Icons.show_chart, "Family Activity", "See this week"),
        ],
      ),
    );
  }

  static Widget _box(String t, String s, IconData i) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(i, color: Colors.purple), const SizedBox(height: 8), Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: const TextStyle(color: Colors.grey))]),
    );
  }

  static Widget _rowItem(IconData i, String t, String s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [Icon(i, color: Colors.purple), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: const TextStyle(color: Colors.grey))])), const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey)]),
    );
  }
}

class FamilyChatPage extends StatefulWidget {
  final String familyId;
  final String familyName;
  const FamilyChatPage({super.key, required this.familyId, required this.familyName});
  @override
  State<FamilyChatPage> createState() => _FamilyChatPageState();
}

class _FamilyChatPageState extends State<FamilyChatPage> {
  List<Map<String, dynamic>> msgs = [];
  final ctrl = TextEditingController();
  final nameCtrl = TextEditingController(text: "Me");

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final s = p.getString('chat_${widget.familyId}');
    if (s != null) {
      msgs = List<Map<String, dynamic>>.from((jsonDecode(s) as List).map((e) => Map<String, dynamic>.from(e)));
    }
    setState(() {});
  }

  Future<void> _send() async {
    if (ctrl.text.isEmpty) return;
    msgs.add({"name": nameCtrl.text.isEmpty ? "Me" : nameCtrl.text, "msg": ctrl.text, "me": true});
    ctrl.clear();
    final p = await SharedPreferences.getInstance();
    await p.setString('chat_${widget.familyId}', jsonEncode(msgs));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: Text("${widget.familyName} Chat", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context))),
      body: Column(
        children: [
          Padding(padding: const EdgeInsets.all(10), child: TextField(controller: nameCtrl, decoration: InputDecoration(hintText: "Apna naam likho - jaise Papa, Mummy, Beta", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: const Icon(Icons.person)))),
          Expanded(
            child: msgs.isEmpty
                ? const Center(child: Text("Abhi koi chat nahi hai.\nPehla message bhejo!", textAlign: TextAlign.center))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: msgs.length,
                    itemBuilder: (_, i) {
                      final m = msgs[i];
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(14)),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.purple, fontSize: 12)), Text(m["msg"].toString())]),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(children: [Expanded(child: TextField(controller: ctrl, decoration: InputDecoration(hintText: "Message likho...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))))), const SizedBox(width: 8), CircleAvatar(backgroundColor: Colors.purple, child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _send))]),
          ),
        ],
      ),
    );
  }
}

class FamilyTasksPage extends StatefulWidget {
  final List<bool> tasksDone;
  const FamilyTasksPage({super.key, required this.tasksDone});
  @override
  State<FamilyTasksPage> createState() => _FamilyTasksPageState();
}

class _FamilyTasksPageState extends State<FamilyTasksPage> {
  final List<String> tasks = ["Subah jaldi utho", "Prayer / Puja karo", "Exercise / Walk karo", "Mummy-Papa ki help karo", "1 Ghanta Padhai karo", "Room saaf karo", "Phone kam chalao - Family time"];
  late List<bool> done;

  @override
  void initState() {
    super.initState();
    done = List.from(widget.tasksDone);
  }

  @override
  Widget build(BuildContext context) {
    int c = done.where((e) => e).length;
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Daily Tasks - 7 Tasks", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context, done))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("$c out of 7 Complete", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), const SizedBox(height: 8), LinearProgressIndicator(value: c / 7, color: Colors.white, backgroundColor: Colors.white30)]),
          ),
          const SizedBox(height: 16),
          ...List.generate(7, (i) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [Checkbox(value: done[i], activeColor: Colors.green, onChanged: (v) => setState(() => done[i] = v ?? false)), const SizedBox(width: 8), Expanded(child: Text(tasks[i], style: TextStyle(fontWeight: FontWeight.bold, decoration: done[i] ? TextDecoration.lineThrough : null))), Icon(done[i] ? Icons.check_circle : Icons.circle_outlined, color: done[i] ? Colors.green : Colors.grey)]),
            );
          }),
          const SizedBox(height: 10),
          SizedBox(height: 50, child: ElevatedButton(onPressed: () => Navigator.pop(context, done), style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text("Save Tasks", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
        ],
      ),
    );
  }
}