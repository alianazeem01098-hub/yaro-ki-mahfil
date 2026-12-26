import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  List<Map<String, dynamic>> moments = [];
  String myDp = "";
  String myName = "Me";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    myDp = p.getString('my_profile_dp') ?? "";
    myName = p.getString('my_profile_name') ?? "Me";
    final s = p.getString('real_moments');
    if (s != null) {
      moments = List<Map<String, dynamic>>.from((jsonDecode(s) as List).map((e) => Map<String, dynamic>.from(e)));
    }
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('real_moments', jsonEncode(moments));
  }

  Future<void> _addMoment() async {
    final textCtrl = TextEditingController();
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
                      height: 130,
                      decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)),
                      child: imgPath.isEmpty
                          ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo, color: Colors.purple, size: 32), SizedBox(height: 6), Text("Photo Chuno - Gallery se", style: TextStyle(color: Colors.purple))])
                          : ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(imgPath), fit: BoxFit.cover, width: double.infinity)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(controller: textCtrl, maxLines: 3, decoration: const InputDecoration(hintText: "Kuch bhi likho - apna moment...", border: OutlineInputBorder())),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              ElevatedButton(
                onPressed: () {
                  if (textCtrl.text.isNotEmpty || imgPath.isNotEmpty) {
                    moments.insert(0, {
                      "name": myName,
                      "dp": myDp,
                      "text": textCtrl.text.isEmpty ? "Mera Moment" : textCtrl.text,
                      "image": imgPath,
                      "time": "Abhi",
                      "likes": 0,
                      "liked": false,
                      "boosted": false,
                      "comments": [],
                    });
                    _save();
                    setState(() {});
                  }
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Moment Post ho gaya! Real Moment")));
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
    Map<String, dynamic> m = moments[index];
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
            height: 420,
            child: Column(
              children: [
                const Text("Comments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Expanded(
                  child: comments.isEmpty
                      ? const Center(child: Text("Abhi koi comment nahi hai"))
                      : ListView.builder(itemCount: comments.length, itemBuilder: (_, i) => ListTile(leading: const CircleAvatar(child: Icon(Icons.person, size: 16)), title: Text(comments[i].toString()))),
                ),
                Row(children: [Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: "Comment likho..."))), IconButton(icon: const Icon(Icons.send, color: Colors.purple), onPressed: () { if (c.text.isNotEmpty) { comments.add(c.text); moments[index]["comments"] = comments; _save(); setState(() {}); Navigator.pop(context); } })]),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _myDpWidget() {
    if (myDp.isNotEmpty) {
      return CircleAvatar(radius: 24, backgroundImage: FileImage(File(myDp)));
    }
    return const CircleAvatar(radius: 24, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A0A4A),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text("Moments", style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold)),
            const Text("Yaro ki yaadein", style: TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  _myDpWidget(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: _addMoment,
                      child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(20)), child: const Text("Share your moment...", style: TextStyle(color: Colors.grey))),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(onTap: _addMoment, child: Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: Colors.pink, shape: BoxShape.circle), child: const Icon(Icons.add, color: Colors.white))),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (moments.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: const Column(
                  children: [
                    Icon(Icons.image, size: 50, color: Colors.purple),
                    SizedBox(height: 10),
                    Text("Abhi koi Real Moment nahi hai", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                    SizedBox(height: 6),
                    Text("Upar Share your moment dabake\napna pehla Moment Post karo", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ...List.generate(moments.length, (idx) {
              Map<String, dynamic> m = moments[idx];
              String dp = (m["dp"] ?? "").toString();
              String img = (m["image"] ?? "").toString();
              bool liked = m["liked"] == true;
              bool boosted = m["boosted"] == true;
              int likes = (m["likes"] ?? 0) as int;
              List cmts = m["comments"] ?? [];
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: boosted ? Border.all(color: Colors.orange, width: 2) : null),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        dp.isNotEmpty ? CircleAvatar(radius: 22, backgroundImage: FileImage(File(dp))) : const CircleAvatar(radius: 22, backgroundColor: Colors.purple, child: Icon(Icons.person, color: Colors.white)),
                        const SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m["name"].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), Text(m["time"].toString(), style: const TextStyle(color: Colors.grey))])),
                        if (boosted) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(12)), child: const Text("BOOSTED 🔥", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                        PopupMenuButton<String>(
                          onSelected: (v) { if (v == "delete") { moments.removeAt(idx); _save(); setState(() {}); } },
                          itemBuilder: (_) => [const PopupMenuItem(value: "delete", child: Text("Delete"))],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(m["text"].toString(), style: const TextStyle(fontSize: 16)),
                    if (img.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.file(File(img), width: double.infinity, height: 220, fit: BoxFit.cover)),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              moments[idx]["liked"] = !liked;
                              moments[idx]["likes"] = liked ? likes - 1 : likes + 1;
                            });
                            _save();
                          },
                          child: Row(children: [Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : Colors.grey), const SizedBox(width: 4), Text("$likes", style: const TextStyle(fontWeight: FontWeight.bold))]),
                        ),
                        const SizedBox(width: 20),
                        GestureDetector(onTap: () => _openComments(idx), child: Row(children: [const Icon(Icons.comment_outlined, color: Colors.grey), const SizedBox(width: 4), Text("${cmts.length}", style: const TextStyle(fontWeight: FontWeight.bold))])),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() => moments[idx]["boosted"] = !boosted);
                            _save();
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(boosted ? "Boost hat gaya" : "Moment Boost ho gaya! 🔥")));
                          },
                          child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: boosted ? Colors.orange : Colors.purple, borderRadius: BorderRadius.circular(20)), child: Text(boosted ? "Boosted" : "Boost", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.share, color: Colors.grey),
                        const SizedBox(width: 8),
                        const Icon(Icons.bookmark_border, color: Colors.grey),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}