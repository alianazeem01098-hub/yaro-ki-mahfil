import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  final List<Map<String, dynamic>> moments = [];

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
              TextField(controller: c, decoration: const InputDecoration(hintText: "Kuch likho")),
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
                      child: const Text("📸 Photo"),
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
                      child: const Text("🎥 Reels"),
                    ),
                  ),
                ],
              ),
              if (imgPath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: isVideo ? const Text("🎥 Video Select Ho Gaya") : Image.file(File(imgPath), height: 80),
                ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                if (c.text.isNotEmpty || imgPath.isNotEmpty) {
                  setState(() {
                    moments.insert(0, {
                      "text": c.text.isEmpty ? "Naya Moment 🔥" : c.text,
                      "img": imgPath,
                      "isVideo": isVideo,
                      "likes": 0,
                      "liked": false,
                      "comments": <String>[],
                    });
                  });
                }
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
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(
        builder: (c, setM) => Padding(
          padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(c).viewInsets.bottom + 16),
          child: SizedBox(
            height: 400,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Comments (${(moments[i]["comments"] as List).length})", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 12),
                Expanded(
                  child: (moments[i]["comments"] as List).isEmpty
                      ? const Center(child: Text("Abhi koi comment nahi", style: TextStyle(color: Colors.white60)))
                      : ListView.builder(
                          itemCount: (moments[i]["comments"] as List).length,
                          itemBuilder: (c, j) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                const CircleAvatar(radius: 14, backgroundColor: Color(0xFFFFD700), child: Text("😎", style: TextStyle(fontSize: 12, decoration: TextDecoration.none))),
                                const SizedBox(width: 8),
                                Expanded(child: Text((moments[i]["comments"] as List)[j], style: const TextStyle(color: Colors.white))),
                              ],
                            ),
                          ),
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
                      onTap: () {
                        if (comC.text.trim().isEmpty) return;
                        setState(() {
                          (moments[i]["comments"] as List).add(comC.text.trim());
                        });
                        setM(() {});
                        comC.clear();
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
      ),
    );
  }

  // Moment pe Touch karenge to ye khulega - pura Moment
  void _openMoment(int i) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MomentDetailPage(
          moment: moments[i],
          onLike: () {
            setState(() {
              bool liked = moments[i]["liked"] as bool;
              moments[i]["liked"] = !liked;
              moments[i]["likes"] = (moments[i]["likes"] as int) + (liked ? -1 : 1);
            });
          },
          onComment: (txt) {
            setState(() {
              (moments[i]["comments"] as List).add(txt);
            });
          },
        ),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("Moments", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
      ),
      body: moments.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("📸", style: TextStyle(fontSize: 50, decoration: TextDecoration.none)),
                  SizedBox(height: 10),
                  Text("Abhi koi Moment nahi hai", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  SizedBox(height: 4),
                  Text("Neeche + dabake apna Photo / Reels dalo", style: TextStyle(color: Colors.white60)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: moments.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => _openMoment(i),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A1650),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          CircleAvatar(child: Icon(Icons.person)),
                          SizedBox(width: 10),
                          Text("Yaar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(moments[i]["text"] as String, style: const TextStyle(color: Colors.white)),
                      if ((moments[i]["img"] as String).isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: (moments[i]["isVideo"] as bool)
                                ? Container(
                                    height: 180,
                                    width: double.infinity,
                                    color: Colors.black,
                                    child: const Center(child: Text("🎥 Reels Video", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                  )
                                : Image.file(File(moments[i]["img"] as String), height: 180, width: double.infinity, fit: BoxFit.cover),
                          ),
                        ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                bool liked = moments[i]["liked"] as bool;
                                moments[i]["liked"] = !liked;
                                moments[i]["likes"] = (moments[i]["likes"] as int) + (liked ? -1 : 1);
                              });
                            },
                            child: Row(
                              children: [
                                Icon((moments[i]["liked"] as bool) ? Icons.favorite : Icons.favorite_border, color: (moments[i]["liked"] as bool) ? Colors.red : Colors.white, size: 20),
                                const SizedBox(width: 6),
                                Text("${moments[i]["likes"]}", style: const TextStyle(color: Colors.white)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () => _openComments(i),
                            child: Row(
                              children: [
                                const Icon(Icons.comment, size: 20, color: Colors.white),
                                const SizedBox(width: 6),
                                Text("${(moments[i]["comments"] as List).length}", style: const TextStyle(color: Colors.white)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFD700),
        onPressed: _addMoment,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}

class MomentDetailPage extends StatefulWidget {
  final Map<String, dynamic> moment;
  final VoidCallback onLike;
  final Function(String) onComment;
  const MomentDetailPage({super.key, required this.moment, required this.onLike, required this.onComment});
  @override
  State<MomentDetailPage> createState() => _MomentDetailPageState();
}

class _MomentDetailPageState extends State<MomentDetailPage> {
  TextEditingController comC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    String imgPath = widget.moment["img"] as String;
    bool isVideo = widget.moment["isVideo"] as bool;
    bool liked = widget.moment["liked"] as bool;
    List comments = widget.moment["comments"] as List;
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14082A),
        title: const Text("Moment", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                CircleAvatar(child: Icon(Icons.person)),
                SizedBox(width: 10),
                Text("Yaar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
            const SizedBox(height: 12),
            Text(widget.moment["text"] as String, style: const TextStyle(color: Colors.white, fontSize: 16)),
            const SizedBox(height: 12),
            if (imgPath.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: isVideo
                    ? Container(
                        height: 400,
                        width: double.infinity,
                        color: Colors.black,
                        child: const Center(child: Text("🎥 Reels Video", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
                      )
                    : Image.file(File(imgPath), width: double.infinity, fit: BoxFit.cover),
              ),
            const SizedBox(height: 14),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    widget.onLike();
                    setState(() {});
                  },
                  child: Row(
                    children: [
                      Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : Colors.white, size: 28),
                      const SizedBox(width: 6),
                      Text("${widget.moment["likes"]}", style: const TextStyle(color: Colors.white, fontSize: 16)),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Row(
                  children: [
                    const Icon(Icons.comment, color: Colors.white, size: 26),
                    const SizedBox(width: 6),
                    Text("${comments.length}", style: const TextStyle(color: Colors.white, fontSize: 16)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text("Comments (${comments.length})", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 10),
            for (var cm in comments)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 14, backgroundColor: Color(0xFFFFD700), child: Text("😎", style: TextStyle(fontSize: 12, decoration: TextDecoration.none))),
                    const SizedBox(width: 8),
                    Expanded(child: Text(cm, style: const TextStyle(color: Colors.white))),
                  ],
                ),
              ),
            const SizedBox(height: 10),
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
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    if (comC.text.trim().isEmpty) return;
                    widget.onComment(comC.text.trim());
                    setState(() {});
                    comC.clear();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                    child: const Icon(Icons.send, color: Colors.black),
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