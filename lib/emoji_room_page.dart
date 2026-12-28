import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';
import 'emoji_box.dart';
import 'user_data.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> {
  String? seatEmoji;
  int? seatEmojiIndex;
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
    // FIX - Room me ghuste hi Supercar Entry 4 sec chalegi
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
          setState(() {
            seatEmoji = e;
            seatEmojiIndex = mySeat == -1 ? 0 : mySeat;
          });
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) setState(() { seatEmoji = null; seatEmojiIndex = null; });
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
                  leading: m == myUserName
                      ? UserDP(size: 36)
                      : CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(m[0], style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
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
  }