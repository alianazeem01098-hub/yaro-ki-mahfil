import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});
  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  String familyDp1 = "";
  String familyDp2 = "";
  // Sari Family yahan aayengi - jo bhi banayega wo isme add hogi
  List<Map<String, dynamic>> families = [
    {"name": "Yaro Ki Mahfil", "dp": "", "members": <String>["Yaar"]},
    {"name": "Dost Family", "dp": "", "members": <String>["Yaar"]},
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    familyDp1 = p.getString("family_dp_1") ?? "";
    familyDp2 = p.getString("family_dp_2") ?? "";
    String saved = p.getString("all_families") ?? "";
    if (saved.isNotEmpty) {
      try {
        List decoded = jsonDecode(saved);
        families = decoded.map((e) => {"name": e["name"], "dp": e["dp"], "members": List<String>.from(e["members"])}).toList();
        if (families.isNotEmpty) familyDp1 = families[0]["dp"];
        if (families.length > 1) familyDp2 = families[1]["dp"];
      } catch (_) {}
    }
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("all_families", jsonEncode(families));
    if (families.isNotEmpty) await p.setString("family_dp_1", families[0]["dp"]);
    if (families.length > 1) await p.setString("family_dp_2", families[1]["dp"]);
  }

  Future<void> _pickDp(int which) async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    final p = await SharedPreferences.getInstance();
    setState(() {
      if (which == 1) {
        familyDp1 = img.path;
        if (families.isNotEmpty) families[0]["dp"] = img.path;
      } else {
        familyDp2 = img.path;
        if (families.length > 1) families[1]["dp"] = img.path;
      }
    });
    if (which == 1) {
      await p.setString("family_dp_1", img.path);
    } else {
      await p.setString("family_dp_2", img.path);
    }
    await _save();
  }

  Future<void> _pickDpForFamily(int index) async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    setState(() {
      families[index]["dp"] = img.path;
    });
    await _save();
  }

  Future<void> _createFamily() async {
    TextEditingController nameC = TextEditingController();
    File? dpFile;
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          backgroundColor: const Color(0xFF1A0B30),
          title: const Text("Nayi Family Banao", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () async {
                  final XFile? f = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
                  if (f != null) setD(() => dpFile = File(f.path));
                },
                child: CircleAvatar(
                  radius: 35,
                  backgroundColor: const Color(0xFFFFD700),
                  backgroundImage: dpFile != null ? FileImage(dpFile!) : null,
                  child: dpFile == null ? const Icon(Icons.add_a_photo, color: Colors.black) : null,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameC,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Family ka naam likho",
                  hintStyle: const TextStyle(color: Colors.white38),
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel", style: TextStyle(color: Colors.white60))),
            ElevatedButton(
              onPressed: () async {
                if (nameC.text.trim().isEmpty) return;
                setState(() {
                  families.add({"name": nameC.text.trim(), "dp": dpFile?.path ?? "", "members": <String>["Yaar"]});
                });
                await _save();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)),
              child: const Text("Banao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("Royal Family", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _createFamily,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)),
                child: const Text("+ Family Banao", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // SARI Family yahan aayengi - jo bhi banayega wo yahan aayegi
          for (int i = 0; i < families.length; i++) ...[
            _familyCard(
              families[i]["name"],
              "${(families[i]["members"] as List).length} Members",
              families[i]["dp"],
              () => _pickDpForFamily(i),
              () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FamilyDetailPage(
                      name: families[i]["name"],
                      dp: families[i]["dp"],
                      members: List<String>.from(families[i]["members"]),
                      onAddMember: (m) async {
                        setState(() {
                          (families[i]["members"] as List).add(m);
                        });
                        await _save();
                      },
                    ),
                  ),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 4),
          const Text("Family DP badalne ke liye DP pe click karo, Gallery se lagegi", style: TextStyle(color: Colors.white70)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createFamily,
        backgroundColor: const Color(0xFFFFD700),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  Widget _familyCard(String name, String members, String dp, VoidCallback onTap, VoidCallback onCardTap) {
    return GestureDetector(
      // ✅ Sahi wala - Card pe click karenge to Family ke ANDAR jayega
      onTap: onCardTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFFFD700))),
        child: Row(
          children: [
            // DP pe click karenge to sirf DP badlegi, andar nahi jayega
            GestureDetector(
              onTap: onTap,
              child: CircleAvatar(
                radius: 30,
                backgroundImage: dp.isNotEmpty ? FileImage(File(dp)) : null,
                backgroundColor: Colors.white,
                child: dp.isEmpty ? const Icon(Icons.groups, color: Colors.purple) : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(members, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
          ],
        ),
      ),
    );
  }
}

class FamilyDetailPage extends StatefulWidget {
  final String name;
  final String dp;
  final List<String> members;
  final Function(String) onAddMember;
  const FamilyDetailPage({super.key, required this.name, required this.dp, required this.members, required this.onAddMember});
  @override
  State<FamilyDetailPage> createState() => _FamilyDetailPageState();
}

class _FamilyDetailPageState extends State<FamilyDetailPage> {
  late List<String> members;
  TextEditingController memC = TextEditingController();

  @override
  void initState() {
    super.initState();
    members = List.from(widget.members);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(backgroundColor: const Color(0xFF14082A), title: Text(widget.name, style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: widget.dp.isNotEmpty ? FileImage(File(widget.dp)) : null,
                backgroundColor: Colors.white,
                child: widget.dp.isEmpty ? const Icon(Icons.groups, size: 40, color: Colors.purple) : null,
              ),
            ),
            const SizedBox(height: 12),
            Center(child: Text(widget.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))),
            const SizedBox(height: 20),
            Text("Members (${members.length})", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: members.isEmpty
                  ? const Center(child: Text("Abhi koi Member nahi hai", style: TextStyle(color: Colors.white60)))
                  : ListView.builder(
                      itemCount: members.length,
                      itemBuilder: (c, i) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          tileColor: const Color(0xFF2A1650),
                          title: Text(members[i], style: const TextStyle(color: Colors.white)),
                          leading: CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(members[i][0], style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
                        ),
                      ),
                    ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: memC,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Member ka naam likho...",
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    if (memC.text.trim().isEmpty) return;
                    setState(() {
                      members.add(memC.text.trim());
                    });
                    widget.onAddMember(memC.text.trim());
                    memC.clear();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                    child: const Icon(Icons.add, color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}