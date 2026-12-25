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
  int pkMinutes = 10;
  String bigGift = '';
  String bigEmoji = '';
  List<String> gifters = ['A', 'S', 'N'];
  List<String> members = ['love kush (Host)', 'Ayesha', 'Bilal', 'Noor'];
  List<String> blocked = ['Fake User 1'];
  List<String> kicked = ['Fake User 2'];
  List<String> downloads = ['Golden Frame', 'Party Lights'];
  List<Map<String, String>> chats = [
    {'name': 'Ayesha', 'msg': 'Hello everyone'},
    {'name': 'Bilal', 'msg': 'Nice room'},
  ];
  TextEditingController chatCtrl = TextEditingController();
  TextEditingController nameCtrl = TextEditingController();

  void startPk(int m) {
    Navigator.pop(context);
    pkMinutes = m;
    isPkOn = true;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('PK Shuru - $m Minutes')),
    );
  }

  void sendGift(String name, String coins) {
    Navigator.pop(context);
    bigGift = name;
    if (!gifters.contains('You')) {
      gifters.insert(0, 'You');
    }
    setState(() {});
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        bigGift = '';
        setState(() {});
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name Gift bheja - $coins Coins')),
    );
  }

  void sendEmoji(String name) {
    Navigator.pop(context);
    bigEmoji = name;
    chats.add({'name': 'You', 'msg': name});
    setState(() {});
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        bigEmoji = '';
        setState(() {});
      }
    });
  }

  void sendChat() {
    if (chatCtrl.text.trim().isEmpty) {
      return;
    }
    chats.add({'name': 'You', 'msg': chatCtrl.text});
    chatCtrl.clear();
    setState(() {});
  }

  void openSettings() {
    nameCtrl.text = roomName;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Room Settings',
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Room Ka Naam',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    hintText: 'Room naam likho',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple),
                  onPressed: () {
                    if (nameCtrl.text.isNotEmpty) {
                      roomName = nameCtrl.text;
                    }
                    setState(() {});
                    Navigator.pop(context);
                  },
                  child: const Text('Naam Save Karo',
                      style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 12),
                const Text('Room DP',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.purple,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Room DP badal di gayi')),
                        );
                      },
                      child: const Text('DP Badlo'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Room Background',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _colorDot(const Color(0xFF2A1052)),
                    _colorDot(Colors.black),
                    _colorDot(Colors.teal),
                    _colorDot(Colors.pink),
                    _colorDot(Colors.blue),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Seat Kam / Jyada',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle,
                          color: Colors.purple),
                      onPressed: () {
                        if (seatCount > 2) {
                          seatCount--;
                        }
                        setState(() {});
                      },
                    ),
                    Text('$seatCount Seats',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold)),
                    IconButton(
                      icon:
                          const Icon(Icons.add_circle, color: Colors.purple),
                      onPressed: () {
                        if (seatCount < 12) {
                          seatCount++;
                        }
                        setState(() {});
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Download Kiya Hua - Mere Room Me Aayega',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (int i = 0; i < downloads.length; i++)
                      Chip(
                        label: Text(downloads[i]),
                        backgroundColor: Colors.purple.shade50,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        if (!downloads.contains('Neon Lights')) {
                          downloads.add('Neon Lights');
                        }
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'Neon Lights Download ho gaya - Room me aa gaya')),
                        );
                      },
                      child: const Text('Neon Lights Download'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        if (!downloads.contains('VIP Frame')) {
                          downloads.add('VIP Frame');
                        }
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'VIP Frame Download ho gaya - Room me aa gaya')),
                        );
                      },
                      child: const Text('VIP Frame Download'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const CircleAvatar(
                      backgroundColor: Colors.purple,
                      child: Icon(Icons.group, color: Colors.white)),
                  title: const Text('Member List'),
                  subtitle: Text(members.join(', ')),
                ),
                ListTile(
                  leading: const CircleAvatar(
                      backgroundColor: Colors.purple,
                      child: Icon(Icons.admin_panel_settings,
                          color: Colors.white)),
                  title: const Text('Admin Dena'),
                  subtitle: const Text('love kush ko Admin banao'),
                ),
                ListTile(
                  leading: const CircleAvatar(
                      backgroundColor: Colors.purple,
                      child: Icon(Icons.block, color: Colors.white)),
                  title: const Text('Block Se Nikalna'),
                  subtitle: Text(blocked.join(', ')),
                  onTap: () {
                    blocked.clear();
                    setState(() {});
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const CircleAvatar(
                      backgroundColor: Colors.purple,
                      child: Icon(Icons.person_off, color: Colors.white)),
                  title: const Text('Kick Se Nikalna'),
                  subtitle: Text(kicked.join(', ')),
                  onTap: () {
                    kicked.clear();
                    setState(() {});
                    Navigator.pop(context);
                  },
                ),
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
        bgColor = c;
        setState(() {});
      },
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: c,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey),
        ),
      ),
    );
  }

  void openPk() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('PK Time Set Karo',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Kitne minute ka PK karna hai?',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _pkBtn(10),
                  _pkBtn(20),
                  _pkBtn(40),
                  _pkBtn(60),
                ],
              ),
              const SizedBox(height: 14),
              const Text('PK me 2 team banti hai - Left VS Right',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _pkBtn(int m) {
    return GestureDetector(
      onTap: () {
        startPk(m);
      },
      child: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.orange, width: 2),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$m',
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange),
              ),
              const Text(
                'Min',
                style: TextStyle(
                    color: Colors.orange, fontWeight: FontWeight.bold),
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
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Real Gift Bhejo',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Gift seat pe baithe hue ke paas bada hokar jayega',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _giftBtn('Rose', '10'),
                  _giftBtn('Heart', '20'),
                  _giftBtn('Crown', '100'),
                  _giftBtn('Diamond', '500'),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _giftBtn('Car', '1000'),
                  _giftBtn('Castle', '5000'),
                  _giftBtn('Rocket', '2000'),
                  _giftBtn('Lion', '10000'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _giftBtn(String name, String coins) {
    return GestureDetector(
      onTap: () {
        sendGift(name, coins);
      },
      child: Container(
        width: 70,
        height: 78,
        decoration: BoxDecoration(
          color: Colors.pink.shade50,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.pink.shade100),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.card_giftcard, color: Colors.pink, size: 30),
            const SizedBox(height: 4),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('$coins Coins',
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  void openEmoji() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Emoji Bhejo',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Emoji seat wale ki DP pe dikhega',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _emojiBtn('Love'),
                  _emojiBtn('Fire'),
                  _emojiBtn('Clap'),
                  _emojiBtn('Kiss'),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _emojiBtn('Laugh'),
                  _emojiBtn('Star'),
                  _emojiBtn('Angry'),
                  _emojiBtn('Wow'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _emojiBtn(String name) {
    return GestureDetector(
      onTap: () {
        sendEmoji(name);
      },
      child: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: Colors.amber.shade50,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _bottom3D(Widget child, Color c, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [c, c.withOpacity(0.6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: c.withOpacity(0.5),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [bgColor, Colors.purple.shade900, bgColor],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back,
                                color: Colors.white),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                          const CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person, color: Colors.purple),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  roomName,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Text(
                                  'ID: 7767 - Live',
                                  style: TextStyle(
                                      color: Colors.white70, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.check_circle,
                                color: Colors.greenAccent, size: 30),
                            onPressed: openSettings,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const SizedBox(width: 48),
                          const Text('Top Gifter:',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 12)),
                          const SizedBox(width: 6),
                          Row(
                            children: [
                              for (int i = 0;
                                  i < gifters.length && i < 3;
                                  i++)
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 3),
                                  child: CircleAvatar(
                                    radius: 13,
                                    backgroundColor: Colors.amber,
                                    child: Text(
                                      gifters[i],
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.pink,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '+ Follow',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.download,
                          color: Colors.amber, size: 18),
                      const SizedBox(width: 6),
                      const Text(
                        'My Downloads:',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          downloads.join('  •  '),
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: openSettings,
                        child: const Text(
                          'Add +',
                          style: TextStyle(
                              color: Colors.amber,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isPkOn)
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: Row(
                      children: [
                        const Text('PK LIVE',
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        const SizedBox(width: 10),
                        Text('$pkMinutes Min PK',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                        const Spacer(),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red),
                          onPressed: () {
                            isPkOn = false;
                            setState(() {});
                          },
                          child: const Text('PK Band',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4),
                    itemCount: seatCount,
                    itemBuilder: (ctx, i) {
                      bool has = i == 0;
                      String name = has ? 'love kush' : 'Khali Seat';
                      return Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.amber,
                                      Colors.pink,
                                      Colors.purple
                                    ],
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 28,
                                  backgroundColor: i == 0
                                      ? Colors.amber
                                      : Colors.white24,
                                  child: Icon(
                                      has ? Icons.person : Icons.add,
                                      color: Colors.white,
                                      size: 28),
                                ),
                              ),
                              if (i == 0)
                                const Positioned(
                                  right: 0,
                                  top: -4,
                                  child: Text(
                                    'Host',
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              if (bigEmoji.isNotEmpty && i == 0)
                                Positioned(
                                  top: -22,
                                  left: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.amber,
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      bigEmoji,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            name,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 11),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20)),
                    ),
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: chats.length,
                      itemBuilder: (ctx, i) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.purple,
                                child: Text(
                                  chats[i]['name']![0],
                                  style: const TextStyle(
                                      color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      chats[i]['name']!,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                          color: Colors.white),
                                    ),
                                    Text(
                                      chats[i]['msg']!,
                                      style: const TextStyle(
                                          color: Colors.white70),
                                    ),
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
                  color: bgColor,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: chatCtrl,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Chat likho...',
                            hintStyle: const TextStyle(
                                color: Colors.white54),
                            filled: true,
                            fillColor: Colors.white24,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      _bottom3D(
                        const Icon(Icons.send,
                            color: Colors.white, size: 20),
                        Colors.purple,
                        sendChat,
                      ),
                      const SizedBox(width: 5),
                      _bottom3D(
                        Icon(
                            isMuted ? Icons.mic_off : Icons.mic,
                            color: Colors.white,
                            size: 20),
                        isMuted ? Colors.red : Colors.blue,
                        () {
                          isMuted = !isMuted;
                          setState(() {});
                        },
                      ),
                      const SizedBox(width: 5),
                      _bottom3D(
                        const Icon(Icons.card_giftcard,
                            color: Colors.white, size: 20),
                        Colors.pink,
                        openGift,
                      ),
                      const SizedBox(width: 5),
                      _bottom3D(
                        Text(
                          isPkOn ? '$pkMinutes' : 'PK',
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12),
                        ),
                        Colors.orange,
                        openPk,
                      ),
                      const SizedBox(width: 5),
                      _bottom3D(
                        const Icon(Icons.emoji_emotions,
                            color: Colors.white, size: 20),
                        Colors.amber,
                        openEmoji,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (bigGift.isNotEmpty)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.amber, width: 2),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.card_giftcard,
                          color: Colors.amber, size: 90),
                      const SizedBox(height: 10),
                      Text(
                        bigGift,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        'Seat pe bheja gaya - BADA Gift',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}