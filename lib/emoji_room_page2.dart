part of 'emoji_room_page.dart';

extension _EmojiRoomPage2 on _EmojiRoomPageState {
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
              if (members.isEmpty) const Text("Abhi koi member nahi hai", style: TextStyle(color: Colors.white60)),
              for (var m in members)
                ListTile(
                  leading: CircleAvatar(backgroundColor: const Color(0xFFFFD700), child: Text(m.isNotEmpty ? m[0] : "?", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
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
  }

  void openGiftList() {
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
            if (topGifters.isEmpty) const Text("Abhi koi gifter nahi hai", style: TextStyle(color: Colors.white60)),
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
}