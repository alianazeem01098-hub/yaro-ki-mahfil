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
                        "dp": "",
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

  Widget _dpAvatar(String dp, double r) {
    if (dp.isNotEmpty) {
      return CircleAvatar(radius: r, backgroundImage: FileImage(File(dp)));
    }
    return CircleAvatar(radius: r, backgroundColor: Colors.purple, child: const Icon(Icons.groups, color: Colors.white));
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
                _dpAvatar((f["dp"] ?? "").toString(), 26),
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
    fam["dp"] ??= "";
  }

  void _update() {
    widget.onUpdate?.call(fam);
    setState(() {});
  }

  Future<void> _pickDP() async {
    final picker = ImagePicker();
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      fam["dp"] = img.path;
      _update();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Family DP lag gayi - Gallery se!")));
    }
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

  void _addMoment() async {
    final titleCtrl = TextEditingController();
    String imgPath = "";
    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) {
          return AlertDialog(
            title: const Text("Apna Moment Post Karo"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () async {
                      final picker = ImagePicker();
                      final XFile? img = await picker.pickImage(source: ImageSource.gallery);
                      if (img != null) {
                        imgPath = img.path;
                        setD(() {});
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      height: 120,
                      decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)),
                      child: imgPath.isEmpty ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo, color: Colors.purple, size: 30), Text("Photo Chuno - Gallery se", style: TextStyle(color: Colors.purple))]) : ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(imgPath), fit: BoxFit.cover, width: double.infinity)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(controller: titleCtrl, decoration: const InputDecoration(hintText: "Kuch bhi likho - apna moment...", border: OutlineInputBorder())),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.isNotEmpty || imgPath.isNotEmpty) {
                    List m = List.from(fam["moments"] ?? []);
                    m.insert(0, {"title": titleCtrl.text.isEmpty ? "Mera Moment" : titleCtrl.text, "time": "Abhi", "image": imgPath, "likes": 0, "liked": false, "boosted": false, "comments": [], "name": "Me", "dp": fam["dp"].toString()});
                    fam["moments"] = m;
                    _update();
                  }
                  Navigator.pop(context);
                },
                child: const Text("Post Karo"),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openComments(int index) {
    List moments = List.from(fam["moments"] ?? []);
    Map<String, dynamic> m = Map<String, dynamic>.from(moments[index]);
    List comments = List.from(m["comments"] ?? []);
    final c = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.all(16),
            height: 400,
            child: Column(
              children: [
                const Text("Comments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Expanded(
                  child: comments.isEmpty ? const Center(child: Text("Abhi koi comment nahi hai")) : ListView.builder(itemCount: comments.length, itemBuilder: (_, i) => ListTile(leading: const CircleAvatar(child: Icon(Icons.person, size: 16)), title: Text(comments[i].toString()))),
                ),
                Row(children: [Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: "Comment likho..."))), IconButton(icon: const Icon(Icons.send, color: Colors.purple), onPressed: () { if (c.text.isNotEmpty) { comments.add(c.text); m["comments"] = comments; moments[index] = m; fam["moments"] = moments; _update(); Navigator.pop(context); } })]),
              ],
            ),
          ),
        );
      },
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
      initialTasks = List.generate(6, (_) => false);
    } else {
      initialTasks = current.map((e) => e == true).toList();
      while (initialTasks.length < 6) { initialTasks.add(false); }
      if (initialTasks.length > 6) initialTasks = initialTasks.sublist(0, 6);
    }
    final res = await Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyTasksPage(tasksDone: initialTasks)));
    if (res != null) {
      fam["tasks"] = res;
      _update();
    }
  }

  Widget _familyDp() {
    String dp = (fam["dp"] ?? "").toString();
    if (dp.isNotEmpty) return CircleAvatar(radius: 32, backgroundImage: FileImage(File(dp)));
    return const CircleAvatar(radius: 32, backgroundColor: Colors.white, child: Icon(Icons.groups, color: Colors.purple, size: 30));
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
                          _familyDp(),
                          Positioned(bottom: 0, right: 0, child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle), child: const Icon(Icons.camera_alt, size: 14, color: Colors.white))),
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
                        child: const Row(children: [Icon(Icons.edit, size: 14, color: Colors.white), SizedBox(width: 4), Text("Edit", style: TextStyle(color: Colors.white))]),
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
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyChatPage(familyId: fam["id"].toString(), familyName: fam["name"].toString(), familyDp: (fam["dp"] ?? "").toString()))),
                  child: _box("Family Chat", "Talk with everyone", Icons.chat),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(onTap: _openTasks, child: _box("Daily Tasks", "$doneTasks out of 6", Icons.task)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: _addMoment,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                _familyDpSmall(),
                const SizedBox(width: 10),
                const Expanded(child: Text("Share your moment...", style: TextStyle(color: Colors.grey))),
                Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Colors.purple, shape: BoxShape.circle), child: const Icon(Icons.add, color: Colors.white, size: 18)),
              ]),
            ),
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
          if (moments.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: const Column(children: [Icon(Icons.image, size: 40, color: Colors.purple), SizedBox(height: 8), Text("Abhi koi Real Moment nahi hai", style: TextStyle(fontWeight: FontWeight.bold)), Text("Upar Share your moment dabake apna Moment Post karo", style: TextStyle(color: Colors.grey), textAlign: TextAlign.center)]),
            ),
          ...List.generate(moments.length, (idx) {
            Map<String, dynamic> m = Map<String, dynamic>.from(moments[idx]);
            String mImg = (m["image"] ?? "").toString();
            String mDp = (m["dp"] ?? "").toString();
            bool liked = m["liked"] == true;
            bool boosted = m["boosted"] == true;
            int likes = (m["likes"] ?? 0) as int;
            List cmts = m["comments"] ?? [];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: boosted ? Border.all(color: Colors.orange, width: 2) : null),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    mDp.isNotEmpty ? CircleAvatar(radius: 20, backgroundImage: FileImage(File(mDp))) : const CircleAvatar(radius: 20, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white, size: 18)),
                    const SizedBox(width: 10),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold)), Text(m["time"].toString(), style: const TextStyle(color: Colors.grey, fontSize: 12))])),
                    if (boosted) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(12)), child: const Text("BOOSTED 🔥", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                  ]),
                  const SizedBox(height: 10),
                  Text(m["title"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  if (mImg.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(mImg), width: double.infinity, height: 200, fit: BoxFit.cover)),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          List mm = List.from(fam["moments"] ?? []);
                          Map<String, dynamic> nm = Map<String, dynamic>.from(mm[idx]);
                          nm["liked"] = !liked;
                          nm["likes"] = liked ? likes - 1 : likes + 1;
                          mm[idx] = nm;
                          fam["moments"] = mm;
                          _update();
                        },
                        child: Row(children: [Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : Colors.grey), const SizedBox(width: 4), Text("$likes")]),
                      ),
                      const SizedBox(width: 16),
                      GestureDetector(onTap: () => _openComments(idx), child: Row(children: [const Icon(Icons.comment_outlined, color: Colors.grey), const SizedBox(width: 4), Text("${cmts.length}")]) ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          List mm = List.from(fam["moments"] ?? []);
                          Map<String, dynamic> nm = Map<String, dynamic>.from(mm[idx]);
                          nm["boosted"] = !boosted;
                          mm[idx] = nm;
                          fam["moments"] = mm;
                          _update();
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(boosted ? "Boost hat gaya" : "Moment Boost ho gaya! 🔥")));
                        },
                        child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: boosted ? Colors.orange : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(boosted ? "Boosted" : "Boost", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 14),
          _rowItem(Icons.card_giftcard, "Family Rewards", "Earn points together"),
          _rowItem(Icons.calendar_today, "Family Calendar", "Upcoming events"),
          _rowItem(Icons.show_chart, "Family Activity", "See this week"),
        ],
      ),
    );
  }

  Widget _familyDpSmall() {
    String dp = (fam["dp"] ?? "").toString();
    if (dp.isNotEmpty) return CircleAvatar(radius: 20, backgroundImage: FileImage(File(dp)));
    return const CircleAvatar(radius: 20, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white));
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
  final String familyDp;
  const FamilyChatPage({super.key, required this.familyId, required this.familyName, required this.familyDp});
  @override
  State<FamilyChatPage> createState() => _FamilyChatPageState();
}

class _FamilyChatPageState extends State<FamilyChatPage> {
  List<Map<String, dynamic>> msgs = [];
  final ctrl = TextEditingController();
  final nameCtrl = TextEditingController(text: "Me");
  String myDp = "";

  @override
  void initState() {
    super.initState();
    myDp = widget.familyDp;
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

  Future<void> _pickMyDp() async {
    final picker = ImagePicker();
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() => myDp = img.path);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Teri DP lag gayi - ab chat me dikhegi")));
    }
  }

  Future<void> _send() async {
    if (ctrl.text.isEmpty) return;
    msgs.add({"name": nameCtrl.text.isEmpty ? "Me" : nameCtrl.text, "msg": ctrl.text, "dp": myDp});
    ctrl.clear();
    final p = await SharedPreferences.getInstance();
    await p.setString('chat_${widget.familyId}', jsonEncode(msgs));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.purple, title: Text("${widget.familyName} Chat", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context))),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.purple.shade50,
            child: Row(
              children: [
                GestureDetector(onTap: _pickMyDp, child: myDp.isNotEmpty ? CircleAvatar(radius: 22, backgroundImage: FileImage(File(myDp))) : const CircleAvatar(radius: 22, backgroundColor: Colors.purple, child: Icon(Icons.camera_alt, color: Colors.white, size: 18))),
                const SizedBox(width: 10),
                Expanded(child: TextField(controller: nameCtrl, style: const TextStyle(color: Colors.black), decoration: InputDecoration(hintText: "Apna naam - Papa / Mummy / Beta", hintStyle: const TextStyle(color: Colors.grey), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), fillColor: Colors.white, filled: true))),
                const SizedBox(width: 6),
                const Text("DP ke liye\nPhoto pe tap karo", style: TextStyle(fontSize: 10, color: Colors.grey), textAlign: TextAlign.center),
              ],
            ),
          ),
          Expanded(
            child: msgs.isEmpty
                ? const Center(child: Text("Abhi koi chat nahi hai.\nPehla message bhejo!", textAlign: TextAlign.center, style: TextStyle(color: Colors.black)))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: msgs.length,
                    itemBuilder: (_, i) {
                      final m = msgs[i];
                      String dp = (m["dp"] ?? "").toString();
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          dp.isNotEmpty ? CircleAvatar(radius: 18, backgroundImage: FileImage(File(dp))) : const CircleAvatar(radius: 18, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white, size: 16)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(14)),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.purple, fontSize: 12)), const SizedBox(height: 2), Text(m["msg"].toString(), style: const TextStyle(color: Colors.black))]),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.white,
            child: Row(children: [Expanded(child: TextField(controller: ctrl, style: const TextStyle(color: Colors.black), decoration: InputDecoration(hintText: "Message likho...", hintStyle: const TextStyle(color: Colors.grey), border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)), fillColor: Colors.grey.shade100, filled: true))), const SizedBox(width: 8), CircleAvatar(backgroundColor: Colors.purple, child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _send))]),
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
  final List<String> tasks = [
    "Family me ek Msg karna",
    "New Member ko Gift send karna",
    "10 Minute Family Room me baithna",
    "Family Member ko Room me Gift send karna",
    "Ek Moment Like karna",
    "Ek Moment Post karna",
  ];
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
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.purple, title: const Text("Daily Tasks - 6 Tasks", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context, done))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("$c out of 6 Complete", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), const SizedBox(height: 8), LinearProgressIndicator(value: c / 6, color: Colors.white, backgroundColor: Colors.white30)]),
          ),
          const SizedBox(height: 16),
          ...List.generate(6, (i) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.grey.shade200)),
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