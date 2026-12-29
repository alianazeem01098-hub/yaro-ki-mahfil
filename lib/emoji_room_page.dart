import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'emoji_box.dart';
import 'user_data.dart';
import 'room_entry.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> {
  Map<int, String> seatEmojis = {};
  String roomDP = "🙂";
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
  int bgIndex = 0;
  late String myUserID;
  late String myUserName;
  bool showEntry = true;
  String entryType = "vip";
  List<String> blocked = [];
  List<String> members = ["Aman", "Rahul", "Simran", "Priya", "Vikash", "Neha"];
  List<String> admins = [];
  List<int> giftP = [5, 10, 20, 50, 100, 500];
  List<String> giftE = ["🌹", "🎁", "💎", "👑", "🚗", "🏰"];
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
    [const Color(0xFF1A0B30), const Color(0xFF3A0B60)],
    [const Color(0xFF1A0B30), const Color(0xFF0B4060)],
    [const Color(0xFF1A0B30), const Color(0xFF600B2A)],
    [const Color(0xFF1A0B30), const Color(0xFF0B6040)],
    [const Color(0xFF1A0B30), const Color(0xFF60400B)],
    [const Color(0xFF1A0B30), const Color(0xFF2A1A36)],
  ];

  String get myProfileDpPath => UserData.dpFile.value?.path ?? "";

  @override
  void initState() {
    super.initState();
    myUserID = "User${DateTime.now().millisecondsSinceEpoch}";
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
        onEmojiSelected: (e) {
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
                  fillColor: Colors.black54,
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
              child: Container(
                padding: const EdgeInsets.all(11),
                decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                child: const Icon(Icons.send, size: 18, color: Colors.black),
              ),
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
                  leading: CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(m[0], style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
                  title: Text(m, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(admins.contains(m) ? "Admin - Room me hai" : "Room me hai", style: const TextStyle(color: Colors.white60, fontSize: 12)),
                  trailing: GestureDetector(
                    onTap: () {
                      setM(() {
                        if (admins.contains(m)) {
                          admins.remove(m);
                        } else {
                          admins.add(m);
                        }
                      });
                      setState(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: admins.contains(m) ? Colors.white : const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)),
                      child: Text(admins.contains(m) ? "Admin" : "Admin Banao", style: const TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }  void openGiftList() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Top Gifters", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            for (var g in topGifters)
              ListTile(
                leading: CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(g["dp"], style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
                title: Text(g["name"], style: const TextStyle(color: Colors.white)),
                trailing: Text("${g["coins"]} coins", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => StatefulBuilder(
        builder: (c, setS) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Room Settings", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 14),
              SwitchListTile(
                title: const Text("Mic On", style: TextStyle(color: Colors.white)),
                value: micOn,
                activeColor: const Color(0xFFFFD700),
                onChanged: (v) { setS(() => micOn = v); setState(() {}); },
              ),
              SwitchListTile(
                title: const Text("Video Room", style: TextStyle(color: Colors.white)),
                value: isVideoRoom,
                activeColor: const Color(0xFFFFD700),
                onChanged: (v) { setS(() => isVideoRoom = v); setState(() {}); },
              ),
              SwitchListTile(
                title: const Text("Room Lock", style: TextStyle(color: Colors.white)),
                value: isLocked,
                activeColor: const Color(0xFFFFD700),
                onChanged: (v) { setS(() => isLocked = v); setState(() {}); },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: ElevatedButton(onPressed: pickDP, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700)), child: const Text("Room DP Badlo", style: TextStyle(color: Colors.black)))),
                  const SizedBox(width: 8),
                  Expanded(child: ElevatedButton(onPressed: pickBG, style: ElevatedButton.styleFrom(backgroundColor: Colors.white), child: const Text("Room BG Badlo", style: TextStyle(color: Colors.black)))),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: ElevatedButton(onPressed: () { setState(() { bgIndex = (bgIndex + 1) % bgs.length; }); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text("BG Color Badlo", style: TextStyle(color: Colors.white)))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0B30),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Gift Bhejo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: List.generate(giftE.length, (i) {
                return GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${giftE[i]} Gift bheja gaya!")));
                  },
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(giftE[i], style: const TextStyle(fontSize: 26)),
                        Text("${giftP[i]} coins", style: const TextStyle(color: Color(0xFFFFD700), fontSize: 10)),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void openPK() {
    setState(() {
      pkOn = !pkOn;
      if (pkOn) {
        pkSec = 0;
        pkTimer?.cancel();
        pkTimer = Timer.periodic(const Duration(seconds: 1), (t) {
          if (!mounted) return;
          setState(() => pkSec++);
        });
      } else {
        pkTimer?.cancel();
      }
    });
  }

  Widget btn(IconData ic, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
            child: Icon(ic, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }

  Widget seat(int index) {
    final s = seats[index];
    final bool isMine = s?["name"] == myUserName;
    return GestureDetector(
      onTap: () => sitOnSeat(index),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isMine ? const Color(0xFFFFD700) : Colors.white30, width: 2),
                  color: Colors.black45,
                ),
                child: s == null
                    ? const Center(child: Text("＋", style: TextStyle(color: Colors.white, fontSize: 22)))
                    : ClipOval(
                        child: s["dp"]!.startsWith("/")
                            ? Image.file(File(s["dp"]!), fit: BoxFit.cover, width: 62, height: 62)
                            : Center(child: Text(s["dp"]!, style: const TextStyle(fontSize: 26))),
                      ),
              ),
              if (seatEmojis.containsKey(index))
                Positioned(
                  top: -2,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: Text(seatEmojis[index]!, style: const TextStyle(fontSize: 14)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(s == null ? "Khali" : s["name"]!, style: const TextStyle(color: Colors.white, fontSize: 11), overflow: TextOverflow.ellipsis),
          Text(isMine ? "Tu" : (s == null ? "" : "Mic On"), style: const TextStyle(color: Colors.white60, fontSize: 9)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // BG
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bgs[bgIndex]),
            ),
            child: roomBGFile != null
                ? Image.file(roomBGFile!, fit: BoxFit.cover, width: double.infinity, height: double.infinity)
                : null,
          ),
          SafeArea(
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20)),
                      const SizedBox(width: 8),
                      GestureDetector(onTap: pickDP, child: dpWidget(22, 20)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(roomName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            Text("ID: ${widget.roomID} • ${members.length} Online", style: const TextStyle(color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => isFollowed = !isFollowed),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: isFollowed ? Colors.white : const Color(0xFFFFD700), borderRadius: BorderRadius.circular(20)),
                          child: Text(isFollowed ? "Following" : "Follow", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(onTap: openMembers, child: const Icon(Icons.group, color: Colors.white)),
                    ],
                  ),
                ),
                // PK Bar
                if (pkOn)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Text("⚡ PK LIVE", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Text("$pkSec sec", style: const TextStyle(color: Colors.white)),
                        const SizedBox(width: 8),
                        GestureDetector(onTap: openPK, child: const Text("Band Karo", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                const SizedBox(height: 10),
                // Seats - 2 Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [seat(0), seat(1), seat(2), seat(3)]),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [seat(4), seat(5), seat(6), seat(7)]),
                ),
                const Spacer(),
                // IB Msgs
                SizedBox(
                  height: 110,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: ibMsgs.length,
                    itemBuilder: (c, i) {
                      final m = ibMsgs[i];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            CircleAvatar(radius: 11, backgroundColor: const Color(0xFFFFD700), child: Text(m["dp"]!, style: const TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold))),
                            const SizedBox(width: 6),
                            Flexible(child: Text("${m["name"]}: ${m["msg"]}", style: const TextStyle(color: Colors.white, fontSize: 13), overflow: TextOverflow.ellipsis)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // Bottom Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      btn(Icons.mic, micOn ? "Mic On" : "Mic Off", () => setState(() => micOn = !micOn)),
                      btn(Icons.emoji_emotions, "Emoji", openEmoji),
                      btn(Icons.chat, "IB", openIB),
                      btn(Icons.card_giftcard, "Gift", openGift),
                      btn(Icons.emoji_events, "Top", openGiftList),
                      btn(Icons.flash_on, "PK", openPK),
                      btn(Icons.settings, "Setting", openSettings),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // ENTRY - Panther Transparent - VIP / SVIP / KING hat gaya
          if (showEntry)
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => showEntry = false),
                child: Container(
                  color: Colors.transparent,
                  child: const Center(
                    child: RoomEntryPanther(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}