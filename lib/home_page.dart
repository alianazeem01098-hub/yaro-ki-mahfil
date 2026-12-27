import 'package:flutter/material.dart';
import 'room_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Fake hata diya - ab khali hai, sirf Follow karenge to aayega
  List<Map<String, String>> followed = [];

  // Fake hata diya - ab khali hai, jo banayega wahi aayega
  List<Map<String, String>> rooms = [];

  void openRoom(String name) {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => RoomPage(title: name)));
  }

  void createRoom() {
    TextEditingController nameC = TextEditingController();
    String selDP = "🎤";
    List<String> dps = ["🎤", "🔥", "👑", "🌹", "⭐", "💎", "🦁", "🎧", "❤️", "🌙"];
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF1A0B30),
        builder: (c) => StatefulBuilder(
            builder: (c, setM) => Padding(
                padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 16,
                    bottom: MediaQuery.of(c).viewInsets.bottom + 16),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Apna Room Banao",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 19)),
                      const SizedBox(height: 14),
                      const Text("Room Ka Naam",
                          style: TextStyle(
                              color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 6),
                      TextField(
                          controller: nameC,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                              hintText: "Room ka naam likho",
                              hintStyle:
                                  const TextStyle(color: Colors.white38),
                              filled: true,
                              fillColor: Colors.white10,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none))),
                      const SizedBox(height: 14),
                      const Text("Room DP Chuno",
                          style: TextStyle(
                              color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 8),
                      Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (var d in dps)
                              GestureDetector(
                                  onTap: () {
                                    setM(() {
                                      selDP = d;
                                    });
                                  },
                                  child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                          color: selDP == d
                                              ? const Color(0xFFFFD700)
                                              : Colors.white10,
                                          shape: BoxShape.circle),
                                      child: Text(d,
                                          style: const TextStyle(
                                              fontSize: 22,
                                              decoration:
                                                  TextDecoration.none))))
                          ]),
                      const SizedBox(height: 16),
                      SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                              onPressed: () {
                                if (nameC.text.trim().isEmpty) return;
                                var nr = {
                                  "name": nameC.text.trim(),
                                  "dp": selDP,
                                  "members": "1 Online",
                                  "host": "Tum"
                                };
                                // SIRF neeche wale Rooms me jayega
                                // Followed me NAHI jayega
                                setState(() {
                                  rooms.insert(0, nr);
                                });
                                Navigator.pop(context);
                                openRoom(nr["name"]!);
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFFFFD700),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14)),
                              child: const Text("Room Banao",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold)))),
                      const SizedBox(height: 10),
                    ]))));
  }

  void toggleFollow(Map<String, String> r) {
    setState(() {
      bool already = followed.any((f) => f["name"] == r["name"]);
      if (already) {
        followed.removeWhere((f) => f["name"] == r["name"]);
      } else {
        followed.insert(0, r);
      }
    });
  }

  bool isFollowed(Map<String, String> r) {
    return followed.any((f) => f["name"] == r["name"]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14082A),
      appBar: AppBar(
          backgroundColor: const Color(0xFF14082A),
          title: const Text("Yaro Ki Mahfil",
              style: TextStyle(
                  color: Color(0xFFFFD700), fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Followed Rooms",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17)),
                    GestureDetector(
                        onTap: createRoom,
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                                color: const Color(0xFFFFD700),
                                borderRadius: BorderRadius.circular(20)),
                            child: const Text("+ Room Banao",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold)))),
                  ]),
              const SizedBox(height: 12),
              followed.isEmpty
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(14)),
                      child: const Text(
                          "Abhi koi Followed Room nahi hai\nNeeche se kisi Room ko Follow karo, wo yahan aayega",
                          style: TextStyle(
                              color: Colors.white60, fontSize: 13)),
                    )
                  : SizedBox(
                      height: 92,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: followed.length,
                          itemBuilder: (c, i) {
                            var r = followed[i];
                            return GestureDetector(
                              onTap: () => openRoom(r["name"]!),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(right: 12),
                                child: Column(children: [
                                  Stack(children: [
                                    Container(
                                        padding:
                                            const EdgeInsets.all(3),
                                        decoration: const BoxDecoration(
                                            color: Color(0xFFFFD700),
                                            shape: BoxShape.circle),
                                        child: CircleAvatar(
                                            radius: 30,
                                            backgroundColor: const Color(
                                                0xFF2A1650),
                                            child: Text(r["dp"]!,
                                                style: const TextStyle(
                                                    fontSize: 28,
                                                    decoration: TextDecoration
                                                        .none)))),
                                    Positioned(
                                        bottom: 2,
                                        right: 2,
                                        child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5, vertical: 2),
                                            decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: const Text("LIVE",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 7,
                                                    fontWeight:
                                                        FontWeight.bold)))),
                                  ]),
                                  const SizedBox(height: 4),
                                  SizedBox(
                                      width: 68,
                                      child: Text(r["name"]!,
                                          maxLines: 1,
                                          overflow:
                                              TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 11))),
                                ]),
                              ),
                            );
                          }),
                    ),
              const SizedBox(height: 16),
              const Text("Sabke Live Rooms",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text(
                  "Jo bhi App Download karke Room banayega, wo apne aap yahan aayega",
                  style: TextStyle(color: Colors.white60, fontSize: 12)),
              const SizedBox(height: 10),
              rooms.isEmpty
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                          color: const Color(0xFF2A1650),
                          borderRadius: BorderRadius.circular(18)),
                      child: const Column(children: [
                        Text("🎤",
                            style: TextStyle(
                                fontSize: 40,
                                decoration: TextDecoration.none)),
                        SizedBox(height: 10),
                        Text("Abhi koi Live Room nahi hai",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        SizedBox(height: 4),
                        Text("Upar + Room Banao dabake pehla Room banao",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white60)),
                      ]),
                    )
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.85,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10),
                      itemCount: rooms.length,
                      itemBuilder: (c, i) {
                        var r = rooms[i];
                        bool fol = isFollowed(r);
                        return GestureDetector(
                          onTap: () => openRoom(r["name"]!),
                          child: Container(
                            decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [
                                  Color(0xFF2A1650),
                                  Color(0xFF4A1D6B)
                                ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight),
                                borderRadius: BorderRadius.circular(18)),
                            child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Stack(children: [
                                    CircleAvatar(
                                        radius: 32,
                                        backgroundColor:
                                            const Color(0xFFFFD700),
                                        child: CircleAvatar(
                                            radius: 30,
                                            backgroundColor: const Color(
                                                0xFF2A1650),
                                            child: Text(r["dp"]!,
                                                style: const TextStyle(
                                                    fontSize: 28,
                                                    decoration: TextDecoration
                                                        .none)))),
                                    Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5, vertical: 2),
                                            decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: const Text("LIVE",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 8,
                                                    fontWeight:
                                                        FontWeight.bold)))),
                                  ]),
                                  const SizedBox(height: 8),
                                  Text(r["name"]!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold)),
                                  Text(
                                      "${r["host"]} • ${r["members"]}",
                                      style: const TextStyle(
                                          color: Colors.white60,
                                          fontSize: 12)),
                                  const SizedBox(height: 8),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                            padding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6),
                                            decoration: BoxDecoration(
                                                color: const Color(0xFFFFD700),
                                                borderRadius:
                                                    BorderRadius.circular(20)),
                                            child: const Text("Room Me Jao",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 11,
                                                    fontWeight:
                                                        FontWeight.bold))),
                                        const SizedBox(width: 6),
                                        GestureDetector(
                                            onTap: () =>
                                                toggleFollow(r),
                                            child: Container(
                                                padding:
                                                    const EdgeInsets.all(7),
                                                decoration: BoxDecoration(
                                                    color: fol
                                                        ? Colors.white
                                                        : Colors.white24,
                                                    shape: BoxShape.circle),
                                                child: Icon(
                                                    fol
                                                        ? Icons.check
                                                        : Icons.add,
                                                    size: 13,
                                                    color: Colors.black))),
                                      ]),
                                ]),
                          ),
                        );
                      },
                    ),
            ]),
      ),
    );
  }
}