import 'package:flutter/material.dart';

class RoomPage extends StatefulWidget {
  final String title;
  const RoomPage({super.key, required this.title});
  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  String roomName = 'Mahfil Room';
  Color bgColor = const Color(0xFF2A1052);
  int seatCount = 8;
  bool isMuted = false;
  bool isPkOn = false;
  List<String> gifters = ['A', 'S', 'N'];
  List<String> members = ['love kush (Host)', 'Ayesha', 'Bilal', 'Noor'];
  List<String> blocked = ['Fake User 1'];
  List<String> kicked = ['Fake User 2'];
  List<Map<String, String>> chats = [
    {'name': 'Ayesha', 'msg': 'Hello everyone'},
    {'name': 'Bilal', 'msg': 'Nice room'},
  ];
  TextEditingController chatCtrl = TextEditingController();
  TextEditingController nameCtrl = TextEditingController();

  void openSettings() {
    nameCtrl.text = roomName;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Text('Room Settings',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const Spacer(),
                  IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context)),
                ]),
                const SizedBox(height: 12),
                const Text('Room Ka Naam',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(
                        hintText: 'Room naam likho',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)))),
                const SizedBox(height: 10),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple),
                    onPressed: () {
                      setState(() {
                        if (nameCtrl.text.isNotEmpty) {
                          roomName = nameCtrl.text;
                        }
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('Naam Save Karo',
                        style: TextStyle(color: Colors.white))),
                const SizedBox(height: 12),
                const Text('Room DP',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Row(children: [
                  const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.purple,
                      child: Icon(Icons.person, color: Colors.white)),
                  const SizedBox(width: 10),
                  ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Room DP badal di gayi')));
                      },
                      child: const Text('DP Badlo')),
                ]),
                const SizedBox(height: 12),
                const Text('Room Background',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(children: [
                  _colorDot(const Color(0xFF2A1052)),
                  _colorDot(Colors.black),
                  _colorDot(Colors.teal),
                  _colorDot(Colors.pink),
                  _colorDot(Colors.blue),
                ]),
                const SizedBox(height: 12),
                const Text('Seat Kam / Jyada',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Row(children: [
                  IconButton(
                      icon: const Icon(Icons.remove_circle,
                          color: Colors.purple),
                      onPressed: () {
                        setState(() {
                          if (seatCount > 2) seatCount--;
                        });
                      }),
                  Text('$seatCount Seats',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  IconButton(
                      icon: const Icon(Icons.add_circle, color: Colors.purple),
                      onPressed: () {
                        setState(() {
                          if (seatCount < 12) seatCount++;
                        });
                      }),
                ]),
                const SizedBox(height: 10),
                ListTile(
                    leading: const CircleAvatar(
                        backgroundColor: Colors.purple,
                        child: Icon(Icons.group, color: Colors.white)),
                    title: const Text('Member List'),
                    subtitle: Text(members.join(', '))),
                ListTile(
                    leading: const CircleAvatar(
                        backgroundColor: Colors.purple,
                        child: Icon(Icons.admin_panel_settings,
                            color: Colors.white)),
                    title: const Text('Admin Dena'),
                    subtitle: const Text('love kush ko Admin banao')),
                ListTile(
                    leading: const CircleAvatar(
                        backgroundColor: Colors.purple,
                        child: Icon(Icons.block, color: Colors.white)),
                    title: const Text('Block Se Nikalna'),
                    subtitle: Text(blocked.join(', ')),
                    onTap: () {
                      setState(() {
                        blocked.clear();
                      });
                      Navigator.pop(context);
                    }),
                ListTile(
                    leading: const CircleAvatar(
                        backgroundColor: Colors.purple,
                        child: Icon(Icons.person_off, color: Colors.white)),
                    title: const Text('Kick Se Nikalna'),
                    subtitle: Text(kicked.join(', ')),
                    onTap: () {
                      setState(() {
                        kicked.clear();
                      });
                      Navigator.pop(context);
                    }),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _colorDot(Color c) {
    return GestureDetector(
      onTap: () {
        setState(() {
          bgColor = c;
        });
      },
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
            color: c, shape: BoxShape.circle, border: Border.all(color: Colors.grey)),
      ),
    );
  }

  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Gift Bhejo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _giftBtn('Rose'),
                  _giftBtn('Heart'),
                  _giftBtn('Crown'),
                  _giftBtn('Diamond'),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _giftBtn('Gift'),
                  _giftBtn('Fire'),
                  _giftBtn('Star'),
                  _giftBtn('Coin'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _giftBtn(String name) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        setState(() {
          if (!gifters.contains('You')) gifters.insert(0, 'You');
        });
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Gift bheja: $name')));
      },
      child: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
            color: Colors.purple.shade50,
            borderRadius: BorderRadius.circular(12)),
        child: Center(
            child: Text(name,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center)),
      ),
    );
  }

  void openEmoji() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _emojiBtn('Smile'),
              _emojiBtn('Love'),
              _emojiBtn('Fire'),
              _emojiBtn('Clap'),
            ],
          ),
        );
      },
    );
  }

  Widget _emojiBtn(String name) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        setState(() {
          chats.add({'name': 'You', 'msg': name});
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12)),
        child: Text(name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context)),
        title: Row(children: [
          const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.purple)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(roomName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis),
                const Text('ID: 7767 - Live',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
        ]),
        actions: [
          Row(children: [
            for (int i = 0; i < gifters.length && i < 3; i++)
              Container(
                margin: const EdgeInsets.only(right: 2),
                child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.amber,
                    child: Text(gifters[i],
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold))),
              ),
          ]),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: Colors.pink, borderRadius: BorderRadius.circular(20)),
            child: const Text('+ Follow',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold)),
          ),
          IconButton(
              icon: const Icon(Icons.check_circle,
                  color: Colors.greenAccent, size: 28),
              onPressed: openSettings),
        ],
      ),
      body: Column(children: [
        Container(
          padding: const EdgeInsets.all(12),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4),
            itemCount: seatCount,
            itemBuilder: (ctx, i) {
              bool has = i == 0;
              String name = has ? 'love kush' : 'Khali Seat';
              return Column(children: [
                Stack(children: [
                  CircleAvatar(
                      radius: 28,
                      backgroundColor:
                          i == 0 ? Colors.amber : Colors.white24,
                      child: Icon(has ? Icons.person : Icons.add,
                          color: Colors.white, size: 28)),
                  if (i == 0)
                    const Positioned(
                        right: 0,
                        top: 0,
                        child: Text('Host',
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold))),
                ]),
                const SizedBox(height: 4),
                Text(name,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 11),
                    overflow: TextOverflow.ellipsis),
              ]);
            },
          ),
        ),
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(20))),
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: chats.length,
              itemBuilder: (ctx, i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                          radius: 14,
                          backgroundColor: Colors.purple,
                          child: Text(chats[i]['name']![0],
                              style: const TextStyle(color: Colors.white))),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(chats[i]['name']!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13)),
                            Text(chats[i]['msg']!),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: chatCtrl,
                decoration: InputDecoration(
                    hintText: 'Chat likho...',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12)),
              ),
            ),
            IconButton(
                icon: const Icon(Icons.send, color: Colors.purple),
                onPressed: () {
                  if (chatCtrl.text.trim().isEmpty) return;
                  setState(() {
                    chats.add({'name': 'You', 'msg': chatCtrl.text});
                    chatCtrl.clear();
                  });
                }),
            IconButton(
                icon: Icon(isMuted ? Icons.mic_off : Icons.mic,
                    color: isMuted ? Colors.red : Colors.purple),
                onPressed: () {
                  setState(() {
                    isMuted = !isMuted;
                  });
                }),
            IconButton(
                icon: const Icon(Icons.card_giftcard, color: Colors.pink),
                onPressed: openGift),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: isPkOn ? Colors.red : Colors.orange),
                onPressed: () {
                  setState(() {
                    isPkOn = !isPkOn;
                  });
                },
                child: Text(isPkOn ? 'PK ON' : 'PK',
                    style: const TextStyle(color: Colors.white))),
            IconButton(
                icon: const Icon(Icons.emoji_emotions, color: Colors.amber),
                onPressed: openEmoji),
          ]),
        ),
      ]),
    );
  }
}