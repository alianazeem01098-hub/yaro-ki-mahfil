import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "love kush";
  String myId = "20007";
  String dp = "https://i.pravatar.cc/300?img=12";
  List<String> dps = [
    "https://i.pravatar.cc/300?img=12",
    "https://i.pravatar.cc/300?img=32",
    "https://i.pravatar.cc/300?img=47",
    "https://i.pravatar.cc/300?img=5",
    "https://i.pravatar.cc/300?img=8",
    "https://i.pravatar.cc/300?img=15",
    "https://i.pravatar.cc/300?img=22",
    "https://i.pravatar.cc/300?img=68",
  ];

  void pickDP() {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("DP Chuno"),
      content: SizedBox(width: 300, height: 300, child: GridView.count(crossAxisCount: 4, children: dps.map((u) => GestureDetector(
        onTap: () { setState(() => dp = u); Navigator.pop(context); },
        child: Padding(padding: EdgeInsets.all(4), child: ClipOval(child: Image.network(u, fit: BoxFit.cover))),
      )).toList())),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("Band"))],
    ));
  }

  void editName() {
    TextEditingController c = TextEditingController(text: name);
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("Naam Badlo"),
      content: TextField(controller: c),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancel")),
        ElevatedButton(onPressed: () { setState(() => name = c.text); Navigator.pop(context); }, child: Text("Save")),
      ],
    ));
  }

  Widget dpCircle(String u, double s) {
    return Container(width: s, height: s,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.pinkAccent, width: 2)),
      child: ClipOval(child: Image.network(u, fit: BoxFit.cover)));
  }

  Widget box(String t, IconData i) {
    return Container(
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white24)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(i, color: Colors.pinkAccent, size: 32), SizedBox(height: 6), Text(t, style: TextStyle(color: Colors.white, fontSize: 12))]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF2A0A4A), Color(0xFF12001F)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(child: SingleChildScrollView(child: Column(children: [
          Padding(padding: EdgeInsets.all(12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(Icons.arrow_back_ios, color: Colors.white),
            Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.pinkAccent)), child: Row(children: [Icon(Icons.edit, color: Colors.pinkAccent, size: 16), SizedBox(width: 4), Text("Edit Profile", style: TextStyle(color: Colors.white))])),
          ])),
          Stack(alignment: Alignment.topRight, children: [
            Stack(alignment: Alignment.bottomRight, children: [
              Container(padding: EdgeInsets.all(4), decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.amber, width: 3)), child: dpCircle(dp, 130)),
              GestureDetector(onTap: pickDP, child: CircleAvatar(backgroundColor: Colors.pink, child: Icon(Icons.camera_alt, color: Colors.white))),
            ]),
            Text("👑", style: TextStyle(fontSize: 32)),
          ]),
          SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(name, style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            IconButton(onPressed: editName, icon: Icon(Icons.edit, color: Colors.white, size: 18)),
            Icon(Icons.verified, color: Colors.pinkAccent),
          ]),
          Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(20)), child: Text("ID  $myId  📋", style: TextStyle(color: Colors.white))),
          SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6), decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.pink, Colors.purple]), borderRadius: BorderRadius.circular(20)), child: Text("🛡️  Lv 1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            SizedBox(width: 10),
            Container(padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6), decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.amber, Colors.orange]), borderRadius: BorderRadius.circular(20)), child: Text("👑  VIP", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
          ]),
          SizedBox(height: 16),
          Padding(padding: EdgeInsets.symmetric(horizontal: 14), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Meri 8 DP  👑", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("View All >", style: TextStyle(color: Colors.pinkAccent))])),
          SizedBox(height: 8),
          SizedBox(height: 60, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: 8, itemBuilder: (_, i) => Padding(padding: EdgeInsets.symmetric(horizontal: 4), child: GestureDetector(onTap: pickDP, child: dpCircle(dps[i], 55))))),
          SizedBox(height: 14),
          Padding(padding: EdgeInsets.symmetric(horizontal: 14), child: Row(children: [
            Expanded(child: Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.amber.withOpacity(0.4))), child: Row(children: [Text("💎", style: TextStyle(fontSize: 30)), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Diamonds", style: TextStyle(color: Colors.white70)), Text("1250", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))])]))),
            SizedBox(width: 10),
            Expanded(child: Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.amber.withOpacity(0.4))), child: Row(children: [Text("🪙", style: TextStyle(fontSize: 30)), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Coins", style: TextStyle(color: Colors.white70)), Text("5600", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))])]))),
          ])),
          SizedBox(height: 14),
          Padding(padding: EdgeInsets.symmetric(horizontal: 14), child: GridView.count(crossAxisCount: 4, shrinkWrap: true, physics: NeverScrollableScrollPhysics(), mainAxisSpacing: 10, crossAxisSpacing: 10, children: [
            box("My Room", Icons.meeting_room), box("My Family", Icons.family_restroom), box("My Bag", Icons.shopping_bag), box("My Pack", Icons.card_giftcard),
            box("Shop", Icons.store), box("VIP Center", Icons.workspace_premium), box("Settings", Icons.settings), box("My Level", Icons.bar_chart),
            box("My Gifts", Icons.card_giftcard), box("My Moments", Icons.camera), box("My Ranking", Icons.emoji_events), box("My Tasks", Icons.task),
          ])),
          SizedBox(height: 20),
        ])))),
      ),
    );
  }
}