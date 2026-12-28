import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  List<Map<String, dynamic>> moments = [];

  @override
  void initState() {
    super.initState();
    _loadMoments();
  }

  // FIX 1 - App khulte hi purane Moment wapas layega
  Future<void> _loadMoments() async {
    final p = await SharedPreferences.getInstance();
    String? saved = p.getString("moments_list_v2");
    if (saved != null && saved.isNotEmpty) {
      List decoded = jsonDecode(saved);
      moments = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
      setState(() {});
    }
  }

  // FIX 2 - Har baar Moment ko Save karega - kabhi gayab nahi hoga
  Future<void> _saveMoments() async {
    final p = await SharedPreferences.getInstance();
    await p.setString("moments_list_v2", jsonEncode(moments));
  }

  Future<void> _addMoment() async {
    final c = TextEditingController();
    String imgPath = "";
    bool isVideo = false;
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: const Text("Naya Moment"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: c, decoration: const InputDecoration(hintText: "Kuch likho...")),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 80);
                        if (img != null) {
                          setD(() {
                            imgPath = img.path;
                            isVideo = false;
                          });
                        }
                      },
                      child: const Text("Photo"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final vid = await ImagePicker().pickVideo(source: ImageSource.gallery);
                        if (vid != null) {
                          setD(() {
                            imgPath = vid.path;
                            isVideo = true;
                          });
                        }
                      },
                      child: const Text("Reels"),
                    ),
                  ),
                ],
              ),
              if (imgPath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: isVideo
                      ? const Text("Video Select Ho Gaya")
                      : Image.file(File(imgPath), height: 80),
                ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () async {
                if (c.text.isEmpty && imgPath.isEmpty) return;
                setState(() {
                  moments.insert(0, {
                    "text": c.text.isEmpty ? "Naya Moment" : c.text,
                    "img": imgPath,
                    "isVideo": isVideo,
                    "likes": 0,
                    "liked": false,
                    "comments": <String>[],
                  });
                });
                await _saveMoments();
                Navigator.pop(context);
              },
              child: const Text("Post"),
            ),
          ],
        ),
      ),
    );
  }

  void _openComments(int i) {
    TextEditingController comC = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A0B38),
      builder: (c) => StatefulBuilder(
        builder: (c, setB) => Padding(
          padding: EdgeInsets.only(
            left: 16, right: 16, top: 16,
            bottom: MediaQuery.of(c).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Comments (${(moments[i]["comments"] as List).length})", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 12),
              if ((moments[i]["comments"] as List).isEmpty)
                const Text("Abhi koi comment nahi", style: TextStyle(color: Colors.white60)),
              for (var cm in (moments[i]["comments"] as List))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const CircleAvatar(radius: 14, backgroundColor: Color(0xFFFFD700), child: Text("😎", style: TextStyle(fontSize: 12))),
                      const SizedBox(width: 8),
                      Expanded(child: Text(cm, style: const TextStyle(color: Colors.white))),
                    ],
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: comC,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Comment likho...",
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
                    onTap: () async {
                      if (comC.text.trim().isEmpty) return;
                      setB(() {
                        (moments[i]["comments"] as List).add(comC.text.trim());
                      });
                      setState(() {});
                      comC.clear();
                      await _saveMoments();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(11),
                      decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                      child: const Icon(Icons.send, size: 18, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openMoment(int i) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MomentDetailPage(
          moment: moments[i],
          onLike: () async {
            bool liked = moments[i]["liked"] as bool;
            moments[i]["liked"] = !liked;
           