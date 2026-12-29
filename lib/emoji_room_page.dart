import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'emoji_box.dart';
import 'user_data.dart';
import 'room_entry.dart';

part 'emoji_room_page2.dart';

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
  List<String> blocked = [];
  List<String> members = [];
  List<String> admins = [];
  List<int> giftP = [5, 10, 20, 50, 100, 500];
  List<String> giftE = ["🌹", "🎁", "💎", "👑", "🚗", "🏰"];
  List<Map<String, dynamic>> topGifters = [];
  List<Map<String, String>> ibMsgs = [];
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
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
                SizedBox(
                  height: 110,
                  child: ibMsgs.isEmpty
                      ? const Center(child: Text("Abhi koi msg nahi hai", style: TextStyle(color: Colors.white54, fontSize: 13)))
                      : ListView.builder(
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
          // ENTRY - Panther - Transparent + Full Screen
          if (showEntry)
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => showEntry = false),
                child: const RoomEntryPanther(),
              ),
            ),
        ],
      ),
    );
  }
}