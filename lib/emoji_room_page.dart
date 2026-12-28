import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'emoji_box.dart';
import 'user_data.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> {
  Map<int, String> seatEmojis = {};
  String roomDP = "💎";
  String roomName = "Yaro Ki Mahfil";
  File? roomDPFile;
  File? roomBGFile;
  bool isFollowed = false;
  bool pkOn = false;
  int pkSec = 0;
  Timer? pkTimer;
  bool micOn = true;
  bool isVideoRoom = false;
  bool isLocked = false;
  int coins = 100;
  int bgIndex = 0;
  late String myUserID;
  late String myUserName;
  bool showEntry = true;
  String entryType = "vip";
  List<String> blocked = [];
  List<String> members = ["Aman", "Rahul", "Simran", "Priya", "Vikash", "Neha"];
  List<String> admins = [];
  List<int> giftP = [5, 10, 20, 50, 100, 500];
  List<String> giftE = ["🌹", "❤️", "🎁", "👑", "💎", "🚀"];
  List<Map<String, dynamic>> topGifters = [
    {"name": "Aman", "dp": "A", "coins": 1250},
    {"name": "Simran", "dp": "S", "coins": 980},
    {"name": "Rahul", "dp": "R", "coins": 720},
    {"name": "Priya", "dp": "P", "coins": 450},
    {"name": "Vikash", "dp": "V", "coins": 300},
  ];
  List<Map<String, String>> ibMsgs = [
    {"name": "Aman", "dp": "A", "msg": "Hello dosto"},
    {"name": "Simran", "dp": "S", "msg": "Hi, kaise ho sab?"},
    {"name": "Rahul", "dp": "R", "msg": "Room mast lag raha hai"},
  ];
  List<Map<String, String>?> seats = List.filled(8, null);
  List<List<Color>> bgs = [
    [const Color(0xFF1A0B30), const Color(0xFF1A0B30)],
    [const Color(0xFF1A0B30), const Color(0xFF0B1D60)],
    [const Color(0xFF1A0B30), const Color(0xFF5A0B60)],
    [const Color(0xFF1A0B30), const Color(0xFF0B6040)],
    [const Color(0xFF1A0B30), const Color(0xFF60400B)],
    [const Color(0xFF1A0B30), const Color(0xFF600B2A)],
    [const Color(0xFF1A0B30), const Color(0xFF0B3D60)],
    [const Color(0xFF1A0B30), const Color(0xFF2A1B30)],
  ];
  String get myProfileDpPath => UserData.dpFile.value?.path ?? "";
  @override
  void initState() {
    super.initState();
    myUserID = "User_${DateTime.now().millisecondsSinceEpoch}";
    myUserName = UserData.name.value.isNotEmpty ? UserData.name.value : "Yaar";
    UserData.name.addListener(_onNameChanged);
    UserData.dpFile.addListener(_onDpChanged);
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) setState(() => showEntry = false);
    });
  }
  void _onNameChanged() {
    if (!mounted) return;
    setState(() => myUserName = UserData.name.value);
  }
  void _onDpChanged() {
    if (!mounted) return;
    setState(() {});
  }
  @override
  void dispose() {
    pkTimer?.cancel();
    UserData.name.removeListener(_onNameChanged);
    UserData.dpFile.removeListener(_onDpChanged);
    super.dispose();
  }
  Future<void> pickDP() async {
    final XFile? f = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (f == null) return;
    setState(() => roomDPFile = File(f.path));
  }
  Future<void> pickBG() async {
    final XFile? f = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (f == null) return;
    setState(() => roomBGFile = File(f.path));
  }
  Widget dpWidget(double r, double fs) {
    if (roomDPFile != null) {
      return CircleAvatar(radius: r, backgroundImage: FileImage(roomDPFile!));
    }
    return CircleAvatar(
      radius: r,
      backgroundColor: const Color(0xFFFFD700),
      child: Text(roomDP, style: TextStyle(fontSize: fs, decoration: TextDecoration.none)),
    );
  }
  void sitOnSeat(int index) {
    setState(() {
      for (int i = 0; i < seats.length; i++) {
        if (seats[i]?["name"] == myUserName) seats[i] = null;
      }
      if (seats[index] == null) {
        seats[index] = {"name": myUserName, "dp": myProfileDpPath.isNotEmpty ? myProfileDpPath : "😎", "id": myUserID};
      }
    });
  }
  void openEmoji() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => EmojiBox(
        onPick: (e) {
          Navigator.pop(context);
          int mySeat = seats.indexWhere((s) => s?["name"] == myUserName);
          if (mySeat == -1) mySeat = 0;
          setState(() => seatEmojis[mySeat] = e);
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) setState(() => seatEmojis.remove(mySeat));
          });
        },
      ),
    );
  }
  void openIB() {
    TextEditingController msgC = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (c) => Padding(
        padding: EdgeInsets.only(left: 12, right: 12, bottom: MediaQuery.of(c).viewInsets.bottom + 12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: msgC,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Msg likho...",
                  hintStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.black.withOpacity(0.6),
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
                  ibMsgs.add({"name": myUserName, "dp": myProfileDpPath.isNotEmpty ? myProfileDpPath : "😎", "msg": msgC.text.trim()});
                });
                Navigator.pop(context);
              },
              child: Container(padding: const EdgeInsets.all(11), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: const Icon(Icons.send, size: 18, color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
  void openMembers() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(
        builder: (c, setM) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Room Members", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 12),
              for (var m in members)
                ListTile(
                  leading: m == myUserName ? UserDP(size: 36) : CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(m[0], style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
                  title: Text(m, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(admins.contains(m) ? "Admin" : "Room me hai", style: const TextStyle(color: Colors.white60, fontSize: 12)),
                  trailing: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (admins.contains(m)) { admins.remove(m); } else { admins.add(m); }
                      });
                      setM(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: admins.contains(m) ? Colors.white : const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)),
                      child: Text(admins.contains(m) ? "Admin ✓" : "Admin Banao", style: const TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  void openGiftList() {
    var sorted = List<Map<String, dynamic>>.from(topGifters);
    sorted.sort((a, b) => (b["coins"] as int).compareTo(a["coins"] as int));
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Top Gifting List", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            for (int i = 0; i < sorted.length; i++)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: i == 0 ? const Color(0xFFFFD700).withOpacity(0.15) : Colors.white10, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Container(
                      width: 26, height: 26,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: i == 0 ? const Color(0xFFFFD700) : Colors.white24),
                      child: Center(child: Text("${i + 1}", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12))),
                    ),
                    const SizedBox(width: 10),
                    CircleAvatar(radius: 18, backgroundColor: const Color(0xFF2A1650), child: Text(sorted[i]["dp"], style: const TextStyle(fontSize: 16, decoration: TextDecoration.none))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(sorted[i]["name"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                    Text("🪙 ${sorted[i]["coins"]}", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }  void openSettings() {
    TextEditingController nameC = TextEditingController(text: roomName);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(
        builder: (c, setM) => Padding(
          padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(c).viewInsets.bottom + 16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Room Settings", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 14),
                const Text("Room Ka Naam", style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 6),
                TextField(
                  controller: nameC,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Naam likho",
                    hintStyle: const TextStyle(color: Colors.white38),
                    filled: true,
                    fillColor: Colors.white10,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    dpWidget(26, 20),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Room DP - Gallery se", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text("Apni photo lagao", style: TextStyle(color: Colors.white60, fontSize: 11)),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async { await pickDP(); setM(() {}); },
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)),
                      child: const Text("Gallery", style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(12),
                        image: roomBGFile != null ? DecorationImage(image: FileImage(roomBGFile!), fit: BoxFit.cover) : null,
                      ),
                      child: roomBGFile == null ? const Icon(Icons.image, color: Colors.white54) : null,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Room Background - Gallery se", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text("Apni photo lagao - pura dikhega", style: TextStyle(color: Colors.white60, fontSize: 11)),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async { await pickBG(); setM(() {}); },
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)),
                      child: const Text("Gallery", style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text("Ya Color Background", style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    for (int i = 0; i < bgs.length; i++)
                      GestureDetector(
                        onTap: () { setState(() { roomBGFile = null; bgIndex = i; }); setM(() {}); },
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          width: 52, height: 52,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: bgs[i], begin: Alignment.topLeft, end: Alignment.bottomRight),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: bgIndex == i && roomBGFile == null ? const Color(0xFFFFD700) : Colors.transparent, width: 3),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Video Room", style: TextStyle(color: Colors.white)),
                    Switch(value: isVideoRoom, activeColor: const Color(0xFFFFD700), onChanged: (v) { setState(() { isVideoRoom = v; }); setM(() {}); }),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Room Locked", style: TextStyle(color: Colors.white)),
                    Switch(value: isLocked, activeColor: const Color(0xFFFFD700), onChanged: (v) { setState(() { isLocked = v; }); setM(() {}); }),
                  ],
                ),
                const SizedBox(height: 8),
                const Text("Room Block", style: TextStyle(color: Colors.white70, fontSize: 12)),
                for (var m in members)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(m, style: const TextStyle(color: Colors.white)),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            if (blocked.contains(m)) { blocked.remove(m); } else { blocked.add(m); }
                          });
                          setM(() {});
                        },
                        child: Text(blocked.contains(m) ? "Unblock" : "Block", style: const TextStyle(color: Color(0xFFFFD700))),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() { if (nameC.text.trim().isNotEmpty) roomName = nameC.text.trim(); });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)),
                    child: const Text("Save Karo", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => SizedBox(
        height: 380,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text("Coins 🪙 $coins", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10),
                  itemCount: giftE.length,
                  itemBuilder: (c, i) => GestureDetector(
                    onTap: () {
                      setState(() {
                        if (coins >= giftP[i]) {
                          coins -= giftP[i];
                          topGifters[0]["coins"] = (topGifters[0]["coins"] as int) + giftP[i];
                          Navigator.pop(context);
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(giftE[i], style: const TextStyle(fontSize: 30, decoration: TextDecoration.none)),
                          Text("🪙 ${giftP[i]}", style: const TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void openPK() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("PK Timer Chuno", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              child: Row(
                children: [
                  for (int m in [10, 20, 40, 60])
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        setState(() { pkOn = true; pkSec = m * 60; });
                        pkTimer?.cancel();
                        pkTimer = Timer.periodic(const Duration(seconds: 1), (t) {
                          if (pkSec <= 0) {
                            t.cancel();
                            if (mounted) setState(() { pkOn = false; });
                          } else {
                            if (mounted) setState(() { pkSec--; });
                          }
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)),
                        child: Center(child: Text("$m Minute PK", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
  Widget btn(String icon, String label, VoidCallback onTap, {bool active = false}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: active ? const Color(0xFFFFD700) : Colors.black.withOpacity(0.55), shape: BoxShape.circle),
              child: Text(icon, style: const TextStyle(fontSize: 18, decoration: TextDecoration.none)),
            ),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, decoration: TextDecoration.none)),
          ],
        ),
      ),
    );
  }
  Widget seatBox(int index) {
    var s = seats[index];
    bool isEmpty = s == null;
    bool isMe = s?["name"] == myUserName;
    return GestureDetector(
      onTap: () => sitOnSeat(index),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 62, height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isEmpty ? Colors.white.withOpacity(0.25) : Colors.transparent,
                  border: Border.all(color: Colors.white.withOpacity(0.6), width: 1.5),
                ),
                child: Center(
                  child: isEmpty
                      ? const Text("+", style: TextStyle(fontSize: 26, decoration: TextDecoration.none))
                      : isMe
                          ? UserDP(size: 58)
                          : CircleAvatar(
                              radius: 28,
                              backgroundColor: const Color(0xFFFFD700),
                              child: Text(s!["dp"]!.length > 2 ? s["dp"]![0] : s["dp"]!, style: const TextStyle(fontSize: 26, decoration: TextDecoration.none)),
                            ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isEmpty ? "" : s!["name"]!,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 6)]),
              ),
            ],
          ),
          if (seatEmojis.containsKey(index))
            Positioned(
              top: -28, right: -8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.black.withOpacity  Widget seatBox(int index) {
    var s = seats[index];
    bool isEmpty = s == null;
    bool isMe = s?["name"] == myUserName;
    return GestureDetector(
      onTap: () => sitOnSeat(index),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isEmpty ? Colors.white24 : Colors.transparent,
                  border: Border.all(color: Colors.white60, width: 1.5),
                ),
                child: Center(
                  child: isEmpty
                      ? const Text("+", style: TextStyle(fontSize: 26, decoration: TextDecoration.none))
                      : isMe
                          ? UserDP(size: 58)
                          : CircleAvatar(
                              radius: 28,
                              backgroundColor: const Color(0xFFFFD700),
                              child: Text(s!["dp"]!.length > 2 ? s["dp"]![0] : s["dp"]!, style: const TextStyle(fontSize: 26, decoration: TextDecoration.none)),
                            ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isEmpty ? "" : s!["name"]!,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 6)]),
              ),
            ],
          ),
          if (seatEmojis.containsKey(index))
            Positioned(
              top: -28,
              right: -8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.black54, shape: BoxShape.circle, border: Border.all(color: const Color(0xFFFFD700), width: 1.5)),
                child: Text(seatEmojis[index]!, style: const TextStyle(fontSize: 38, decoration: TextDecoration.none)),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var showMsgs = ibMsgs.length > 3 ? ibMsgs.sublist(ibMsgs.length - 3) : ibMsgs;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          if (roomBGFile != null)
            Positioned.fill(child: Image.file(roomBGFile!, fit: BoxFit.cover))
          else
            Positioned.fill(child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: bgs[bgIndex], begin: Alignment.topCenter, end: Alignment.bottomCenter)))),
          Positioned(
            top: 110,
            left: 16,
            right: 16,
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.85),
              itemCount: 8,
              itemBuilder: (c, i) => seatBox(i),
            ),
          ),
          Positioned(
            top: 45,
            left: 12,
            right: 12,
            child: Row(
              children: [
                GestureDetector(
                  onTap: openMembers,
                  child: Container(padding: const EdgeInsets.all(2), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: dpWidget(22, 22)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(roomName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 6)])),
                ),
                GestureDetector(
                  onTap: openGiftList,
                  child: Row(
                    children: [
                      for (int i = 0; i < 3; i++)
                        Container(
                          margin: EdgeInsets.only(left: i == 0 ? 0 : 2),
                          padding: const EdgeInsets.all(1.5),
                          decoration: BoxDecoration(shape: BoxShape.circle, color: i == 0 ? const Color(0xFFFFD700) : Colors.white),
                          child: CircleAvatar(radius: 11, backgroundColor: const Color(0xFF2A1650), child: Text(topGifters[i]["dp"], style: const TextStyle(fontSize: 11, decoration: TextDecoration.none))),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: () { setState(() { isFollowed = !isFollowed; }); },
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(color: isFollowed ? Colors.white : const Color(0xFFFFD700), shape: BoxShape.circle),
                    child: Icon(isFollowed ? Icons.check : Icons.add, size: 14, color: Colors.black),
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: openSettings,
                  child: Container(padding: const EdgeInsets.all(7), decoration: BoxDecoration(color: Colors.black54, shape: BoxShape.circle), child: const Icon(Icons.settings, size: 16, color: Colors.white)),
                ),
              ],
            ),
          ),
          if (pkOn)
            Positioned(
              top: 95,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                  child: Text("PK ${pkSec ~/ 60}:${(pkSec % 60).toString().padLeft(2, '0')}", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
                ),
              ),
            ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 130,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var m in showMsgs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        m["name"] == myUserName
                            ? UserDP(size: 26)
                            : CircleAvatar(
                                radius: 13,
                                backgroundColor: const Color(0xFFFFD700),
                                child: Text(m["dp"]!.length > 2 ? m["dp"]![0] : m["dp"]!, style: const TextStyle(fontSize: 11, decoration: TextDecoration.none)),
                              ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(14)),
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(text: m['name'].toString() + ": ", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontSize: 12)),
                                  TextSpan(text: m['msg'].toString(), style: const TextStyle(color: Colors.white, fontSize: 12)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 78,
            child: Row(
              children: [
                dpWidget(16, 14),
                const SizedBox(width: 8),
                Expanded(child: Text(roomName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 6)]))),
                const Text("❤️ 128", style: TextStyle(color: Colors.white, fontSize: 12, decoration: TextDecoration.none)),
              ],
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 18,
            child: Row(
              children: [
                btn("💬", "IB", openIB),
                btn("😍", "Emoji", openEmoji),
                btn("🎁", "Gift", openGift),
                btn("⚔️", "PK", openPK, active: pkOn),
                btn(micOn ? "🎤" : "🔇", micOn ? "Mic On" : "Mic Off", () { setState(() { micOn = !micOn; }); }, active: micOn),
                btn(isVideoRoom ? "📹" : "🎙️", isVideoRoom ? "Video" : "Audio", () { setState(() { isVideoRoom = !isVideoRoom; }); }),
              ],
            ),
          ),
          if (showEntry)
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => showEntry = false),
                child: Container(
                  color: Colors.transparent,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (entryType == "normal")
                          Column(
                            children: [
                              UserDP(size: 90),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(30)),
                                child: Text("Welcome  •  " + myUserName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, decoration: TextDecoration.none)),
                              ),
                            ],
                          ),
                        if (entryType == "vip")
                          Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Color(0xFFFFD700), width: 3), boxShadow: [BoxShadow(color: Color(0xFFFFD700), blurRadius: 30, spreadRadius: 8)]),
                                child: UserDP(size: 95),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 9),
                                decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFFFD700), Color(0xFFFF8C00)]), borderRadius: BorderRadius.circular(30)),
                                child: Text("VIP ENTRY  •  " + myUserName, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16, decoration: TextDecoration.none)),
                              ),
                              const SizedBox(height: 8),
                              const Text("✨ Golden Light Entry ✨", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 10)])),
                            ],
                          ),
                        if (entryType == "svip")
                          Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Color(0xFFFF0000), width: 3), boxShadow: [BoxShadow(color: Colors.red, blurRadius: 40, spreadRadius: 12), BoxShadow(color: Color(0xFFFFD700), blurRadius: 30, spreadRadius: 6)]),
                                child: UserDP(size: 100),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
                                decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFFF0000), Color(0xFFFFD700)]), borderRadius: BorderRadius.circular(30)),
                                child: Text("SVIP ENTRY  •  " + myUserName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17, decoration: TextDecoration.none)),
                              ),
                              const SizedBox(height: 8),
                              const Text("🔥 Fire Entry 🔥", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 10)])),
                            ],
                          ),
                        if (entryType == "king")
                          Column(
                            children: [
                              const Text("👑", style: TextStyle(fontSize: 60, decoration: TextDecoration.none, shadows: [Shadow(color: Color(0xFFFFD700), blurRadius: 20)])),
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Color(0xFFFFD700), width: 4), boxShadow: [BoxShadow(color: Color(0xFFFFD700), blurRadius: 50, spreadRadius: 15)]),
                                child: UserDP(size: 105),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                                decoration: BoxDecoration(color: const Color(0xFFFFD700), borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Color(0xFFFFD700), blurRadius: 25)]),
                                child: Text("KING ENTRY  •  " + myUserName, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18, decoration: TextDecoration.none)),
                              ),
                              const SizedBox(height: 8),
                              const Text("👑 King Aaya Hai 👑", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black, blurRadius: 10)])),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}