import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _picker = ImagePicker();
  File? myDp;
  String myName = "love kush";
  TextEditingController nameCtrl = TextEditingController(text: "love kush");
  List<String> gridPhotos = [];

  List<String> followers = ["Ayesha", "Bilal", "Noor", "Sona", "Rahul"];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final dp = p.getString('my_profile_dp');
    final n = p.getString('my_profile_name');
    final g = p.getStringList('my_grid_photos') ?? [];
    if (dp != null && File(dp).existsSync()) setState(() => myDp = File(dp));
    if (n != null) setState(() { myName = n; nameCtrl.text = n; });
    setState(() => gridPhotos = g);
  }

  Future<void> _saveGrid() async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList('my_grid_photos', gridPhotos);
  }

  Future<void> pickMyDp() async {
    final XFile? x = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (x != null) {
      final p = await SharedPreferences.getInstance();
      await p.setString('my_profile_dp', x.path);
      setState(() => myDp = File(x.path));
    }
  }

  Future<void> pickGridPhoto() async {
    final XFile? x = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (x != null) {
      setState(() => gridPhotos.add(x.path));
      _saveGrid();
    }
  }

  void editName() {
    showDialog(context: context, builder: (c) => AlertDialog(
      title: const Text("Naam Likho"),
      content: TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: "Apna naam likho")),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        ElevatedButton(onPressed: () async { final p = await SharedPreferences.getInstance(); await p.setString('my_profile_name', nameCtrl.text); setState(() => myName = nameCtrl.text); Navigator.pop(context); }, child: const Text("Save")),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, leading: const Icon(Icons.arrow_back_ios, color: Colors.black), title: const Text("Profile", style: TextStyle(color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold)), centerTitle: true, actions: const [Icon(Icons.settings, color: Colors.black, size: 30), SizedBox(width: 12), Icon(Icons.upload, color: Colors.black, size: 30), SizedBox(width: 12)]),
      body: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 10)]), child: Column(children: [
          Row(children: [
            Stack(children: [
              GestureDetector(onTap: pickMyDp, child: Container(width: 90, height: 90, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.purple, image: myDp != null ? DecorationImage(image: FileImage(myDp!), fit: BoxFit.cover) : null), child: myDp == null ? const Icon(Icons.person, color: Colors.white, size: 50) : null)),
              Positioned(bottom: 0, right: 0, child: GestureDetector(onTap: pickMyDp, child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.purple, shape: BoxShape.circle), child: const Icon(Icons.edit, color: Colors.white, size: 14)))),
            ]),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              GestureDetector(onTap: editName, child: Row(children: [Expanded(child: Text(myName, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)), const Icon(Icons.edit, size: 16, color: Colors.purple)])),
              const SizedBox(height: 6),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFF3E8FF), borderRadius: BorderRadius.circular(12)), child: const Text("ID 20007", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold))),
              const SizedBox(height: 8),
              Row(children: [Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(20)), child: const Text("✦ Lv 1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), const SizedBox(width: 8), Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20)), child: const Text("👑 VIP >", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)))]),
            ])),
          ]),
          const SizedBox(height: 12),
          const Align(alignment: Alignment.centerLeft, child: Text("Just being me ✨", style: TextStyle(color: Colors.grey, fontSize: 16))),
          const SizedBox(height: 12),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Following 128", style: TextStyle(fontSize: 15)), Text("Followers 342", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)), Text("Likes 1.2K", style: TextStyle(fontSize: 15))]),
          const SizedBox(height: 10),
          SizedBox(width: double.infinity, child: ElevatedButton(onPressed: editName, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))), child: const Text("Edit Profile - Naam / DP Badlo", style: TextStyle(color: Colors.white)))),
        ])),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [
          Expanded(child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFE8F4FF), borderRadius: BorderRadius.circular(16)), child: Row(children: [const Text("💎", style: TextStyle(fontSize: 30)), const SizedBox(width: 8), const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Diamonds", style: TextStyle(color: Colors.grey)), Text("1250", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))])]))),
          const SizedBox(width: 12),
          Expanded(child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16)), child: Row(children: [const Text("🪙", style: TextStyle(fontSize: 30)), const SizedBox(width: 8), const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Coins", style: TextStyle(color: Colors.grey)), Text("850", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))])]))),
        ])),
        const SizedBox(height: 20),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text("Profile Pictures", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text("See All >", style: TextStyle(color: Colors.purple, fontSize: 16))])),
        const SizedBox(height: 4),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Jo Follow karega, uski DP yaha aayegi", style: TextStyle(color: Colors.grey, fontSize: 12))),
        const SizedBox(height: 10),
        SizedBox(height: 80, child: ListView.builder(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), itemCount: followers.length, itemBuilder: (_, i) => Container(margin: const EdgeInsets.only(right: 12), child: Column(children: [CircleAvatar(radius: 28, backgroundColor: Colors.purple, child: Text(followers[i][0], style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))), const SizedBox(height: 2), Text(followers[i], style: const TextStyle(fontSize: 11))])))),
        const SizedBox(height: 20),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text("▦ My Grid", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text("Edit >", style: TextStyle(color: Colors.purple, fontSize: 16))])),
        const SizedBox(height: 12),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: GridView.count(crossAxisCount: 4, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 10, crossAxisSpacing: 10, children: [
          _gridItem("Photos", Icons.image),
          _gridItem("Liked", Icons.favorite_border),
          _gridItem("Favorites", Icons.star_border),
          _gridItem("Gifts", Icons.card_giftcard),
          _gridItem("Videos", Icons.videocam_outlined),
          _gridItem("Saved", Icons.bookmark_border),
          _gridItem("Moments", Icons.emoji_emotions_outlined),
          _gridItem("Private", Icons.lock_outline),
          ...List.generate(4, (i) => _addBox(i)),
        ])),
        const SizedBox(height: 20),
      ])),
    );
  }

  Widget _gridItem(String label, IconData icon) {
    return Container(decoration: BoxDecoration(border: Border.all(color: Colors.grey.withOpacity(0.3)), borderRadius: BorderRadius.circular(14)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.purple, size: 30), const SizedBox(height: 6), Text(label, style: const TextStyle(fontSize: 13))]));
  }

  Widget _addBox(int index) {
    if (index < gridPhotos.length) {
      return GestureDetector(onTap: pickGridPhoto, child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), image: DecorationImage(image: FileImage(File(gridPhotos[index])), fit: BoxFit.cover))));
    }
    return GestureDetector(onTap: pickGridPhoto, child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.purple.withOpacity(0.4)), borderRadius: BorderRadius.circular(14)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: const [Icon(Icons.add, color: Colors.purple, size: 30), SizedBox(height: 2), Text("Add", style: TextStyle(fontSize: 13))])));
  }
}