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
      onTap: onCardTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFF2A1650), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFFFD700))),
        child: Row(
          children: [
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
  TextEditingController msgC = TextEditingController();
  // Fake chat hata diya - ab khali hai, jo likhega wahi aayega
  List<Map<String, String>> chats = [];
  List<String> online = [];
  String selectedTab = "chat";

  @override
  void initState() {
    super.initState();
    members = List.from(widget.members);
    // Online me sirf Real wale - jo Join karenge wahi aayenge
    online = List.from(members);
  }

  void _openMembersList() {
    TextEditingController memC = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(
        builder: (c, setM) => Padding(
          padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(c).viewInsets.bottom + 16),
          child: SizedBox(
            height: 450,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Family Join List (${members.length})", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 4),
                const Text("Jisne Family Join ki hogi wo yahan aayega", style: TextStyle(color: Colors.white60, fontSize: 12)),
                const SizedBox(height: 12),
                Expanded(
                  child: members.isEmpty
                      ? const Center(child: Text("Abhi koi Member nahi hai", style: TextStyle(color: Colors.white60)))
                      : ListView.builder(
                          itemCount: members.length,
                          itemBuilder: (c, i) => ListTile(
                            leading: CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(members[i][0].toUpperCase(), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
                            title: Text(members[i], style: const TextStyle(color: Colors.white)),
                            subtitle: const Text("Family Member", style: TextStyle(color: Colors.white60, fontSize: 12)),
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
                          hintText: "Join karne wale ka naam...",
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
                          if (!online.contains(memC.text.trim())) online.add(memC.text.trim());
                        });
                        widget.onAddMember(memC.text.trim());
                        setM(() {});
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
        ),
      ),
    );
  }

  void _openGallery() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img == null) return;
    setState(() {
      chats.add({"name": "Yaar", "dp": "😎", "msg": "📸 Photo bheji"});
    });
  }

  void _openTask() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Family Task", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 10),
            Text("✅ Roz 1 Moment dalo", style: TextStyle(color: Colors.white)),
            SizedBox(height: 8),
            Text("✅ Room me 10 min raho", style: TextStyle(color: Colors.white)),
            SizedBox(height: 8),
            Text("✅ 3 Dosto ko Invite karo", style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  void _openMoment() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Family Moment", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            const Text("Apna Moment Moments wale page pe dalo, wo yahan Family me bhi dikhega", style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)),
                child: const Text("Ok", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openGift() {
    List<String> gifts = ["🌹", "💎", "👑", "🚗", "🏰", "🎁"];
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Gift Bhejo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: gifts.map((g) => GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    chats.add({"name": "Yaar", "dp": "😎", "msg": "Gift bheja $g"});
                  });
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text(g, style: const TextStyle(fontSize: 28, decoration: TextDecoration.none))),
                ),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _openEmoji() {
    List<String> emojis = ["😀", "😂", "❤️", "🔥", "👑", "🎉", "😎", "🥳"];
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: emojis.map((e) => GestureDetector(
            onTap: () {
              Navigator.pop(context);
              setState(() {
                chats.add({"name": "Yaar", "dp": "😎", "msg": e});
              });
            },
            child: Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
              child: Center(child: Text(e, style: const TextStyle(fontSize: 28, decoration: TextDecoration.none))),
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _bottomBtn(String icon, String label, VoidCallback onTap, {bool active = false}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(color: active ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle),
              child: Text(icon, style: const TextStyle(fontSize: 18, decoration: TextDecoration.none)),
            ),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 9, decoration: TextDecoration.none)),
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
        // Upar - Kone pe Gol DP + Naam + Teer wala + Add
        title: Row(
          children: [
            // Kone pe Gol DP - ispe click karenge to Join List khulegi
            GestureDetector(
              onTap: _openMembersList,
              child: CircleAvatar(
                radius: 18,
                backgroundImage: widget.dp.isNotEmpty ? FileImage(File(widget.dp)) : null,
                backgroundColor: Colors.white,
                child: widget.dp.isEmpty ? const Icon(Icons.groups, size: 18, color: Colors.purple) : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(widget.name, style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontSize: 18))),
          ],
        ),
        actions: [
          // Teer wala - + Person - ispe click karenge to Join List khulegi
          IconButton(onPressed: _openMembersList, icon: const Icon(Icons.person_add, color: Colors.white)),
        ],
      ),
      body: Column(
        children: [
          // Upar ek Line me - Jo Online hoge unki DP - Fake hata diya
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white12))),
            child: Row(
              children: [
                const Text("🟢", style: TextStyle(fontSize: 14, decoration: TextDecoration.none)),
                const SizedBox(width: 6),
                Expanded(
                  child: online.isEmpty
                      ? const Text("Koi Online nahi hai", style: TextStyle(color: Colors.white60, fontSize: 12))
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: online.length,
                          itemBuilder: (c, i) => Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(right: 8),
                                child: CircleAvatar(
                                  radius: 18,
                                  backgroundColor: const Color(0xFF2A1650),
                                  child: Text(online[i][0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                                ),
                              ),
                              Positioned(
                                right: 6,
                                bottom: 0,
                                child: Container(width: 10, height: 10, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle, border: Border.all(color: const Color(0xFF14082A), width: 2))),
                              ),
                            ],
                          ),
                        ),
                ),
                GestureDetector(
                  onTap: _openMembersList,
                  child: const Text("Members", style: TextStyle(color: Color(0xFFFFD700), fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          // Pura Field - Chat ke liye
          Expanded(
            child: chats.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("💬", style: TextStyle(fontSize: 40, decoration: TextDecoration.none)),
                        SizedBox(height: 8),
                        Text("Abhi koi Chat nahi hai", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Neeche se Chat karo - Family Members Chat karenge", style: TextStyle(color: Colors.white60, fontSize: 12)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(14),
                    itemCount: chats.length,
                    itemBuilder: (c, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(radius: 16, backgroundColor: const Color(0xFFFFD700), child: Text(chats[i]["dp"]!, style: const TextStyle(fontSize: 12, decoration: TextDecoration.none))),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(text: "${chats[i]["name"]}: ", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontSize: 13)),
                                    TextSpan(text: chats[i]["msg"]!, style: const TextStyle(color: Colors.white, fontSize: 13)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: msgC,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Chat likho...",
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    if (msgC.text.trim().isEmpty) return;
                    setState(() {
                      chats.add({"name": "Yaar", "dp": "😎", "msg": msgC.text.trim()});
                    });
                    msgC.clear();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(11),
                    decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                    child: const Icon(Icons.send, size: 18, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: const BoxDecoration(color: Color(0xFF1A0B30)),
            child: Row(
              children: [
                _bottomBtn("💬", "Chat", () {
                  setState(() => selectedTab = "chat");
                }, active: selectedTab == "chat"),
                _bottomBtn("🖼️", "Gallery", _openGallery),
                _bottomBtn("✅", "Task", _openTask),
                _bottomBtn("📸", "Moment", _openMoment),
                _bottomBtn("🎁", "Gift", _openGift),
                _bottomBtn("😀", "Emoji", _openEmoji),
              ],
            ),
          ),
        ],
      ),
    );
  }
}