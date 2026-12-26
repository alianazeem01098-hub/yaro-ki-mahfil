import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yaro Ki Mahfil',
      theme: ThemeData.dark(),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snap.hasData) return const MainScreen();
        return const LoginScreen();
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  bool isLogin = true;
  bool loading = false;
  Future<void> submit() async {
    if (emailC.text.isEmpty || passC.text.isEmpty) return;
    setState(() => loading = true);
    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(email: emailC.text.trim(), password: passC.text.trim());
      } else {
        UserCredential cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: emailC.text.trim(), password: passC.text.trim());
        await cred.user?.updateDisplayName(nameC.text.trim());
        await FirebaseFirestore.instance.collection('users').doc(cred.user!.uid).set({'name': nameC.text.trim(), 'email': emailC.text.trim(), 'createdAt': FieldValue.serverTimestamp()});
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
    if (mounted) setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yaro Ki Mahfil - Apni ID Banao')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          if (!isLogin) TextField(controller: nameC, decoration: const InputDecoration(labelText: 'Apna Naam')),
          TextField(controller: emailC, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: passC, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: loading ? null : submit, child: Text(isLogin ? 'Login Karo' : 'Nayi ID Banao')),
          TextButton(onPressed: () => setState(() => isLogin = !isLogin), child: Text(isLogin ? 'Nayi ID Hai? Yahan Dabao' : 'Pehle se ID Hai? Login Karo')),
        ]),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;
  final pages = const [HomeTab(), FamilyTab(), LiveTab(), RoomsTab(), MeTab()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Family'),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'Live'),
          BottomNavigationBarItem(icon: Icon(Icons.meeting_room), label: 'Rooms'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Me'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Yaro Ki Mahfil')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Welcome ${user?.displayName ?? user?.email}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Text('Aaj kya karna hai? Neeche se Family, Live ya Rooms me jao.'),
        const SizedBox(height: 20),
        Card(child: ListTile(leading: const Icon(Icons.mic), title: const Text('Live Room me Baitho'), subtitle: const Text('Dosto se baat karo'), onTap: () {})),
        Card(child: ListTile(leading: const Icon(Icons.photo), title: const Text('Moments Dekho'), subtitle: const Text('Yaaro ki photo / yaadein'), onTap: () {})),
      ]),
    );
  }
}

class FamilyTab extends StatelessWidget {
  const FamilyTab({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Family')),
      body: ListView(children: const [
        ListTile(leading: CircleAvatar(child: Icon(Icons.family_restroom)), title: Text('Meri Family'), subtitle: Text('Apne parivaar wale yaar')),
        ListTile(leading: CircleAvatar(child: Icon(Icons.group_add)), title: Text('Naya Group Banao'), subtitle: Text('Apne yaaro ko jodo')),
      ]),
    );
  }
}

class LiveTab extends StatelessWidget {
  const LiveTab({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live')),
      body: const Center(child: Text('Live wale yahan dikhenge\nRooms me jaake Live baitho')),
    );
  }
}

class RoomsTab extends StatelessWidget {
  const RoomsTab({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Rooms - Online')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('rooms').snapshots(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text('Abhi koi Room nahi hai - neeche + se banao'));
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              Map<String, dynamic> d = docs[i].data() as Map<String, dynamic>;
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.mic)),
                title: Text(d['name'] ?? 'Room'),
                subtitle: Text('Host: ${d['host'] ?? ''}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomChat(roomId: docs[i].id, roomName: d['name'] ?? 'Room'))),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final user = FirebaseAuth.instance.currentUser;
          await FirebaseFirestore.instance.collection('rooms').add({'name': '${user?.displayName ?? 'Yaar'} ka Room', 'host': user?.displayName ?? user?.email, 'createdAt': FieldValue.serverTimestamp()});
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class MeTab extends StatelessWidget {
  const MeTab({super.key});
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Me')),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          const SizedBox(height: 10),
          Text(user?.displayName ?? 'Yaar', style: const TextStyle(fontSize: 20)),
          Text(user?.email ?? ''),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () => FirebaseAuth.instance.signOut(), child: const Text('Logout')),
        ]),
      ),
    );
  }
}

class RoomChat extends StatefulWidget {
  final String roomId;
  final String roomName;
  const RoomChat({super.key, required this.roomId, required this.roomName});
  @override
  State<RoomChat> createState() => _RoomChatState();
}

class _RoomChatState extends State<RoomChat> {
  final msgC = TextEditingController();
  Future<void> send() async {
    if (msgC.text.isEmpty) return;
    final user = FirebaseAuth.instance.currentUser;
    await FirebaseFirestore.instance.collection('rooms').doc(widget.roomId).collection('messages').add({'text': msgC.text.trim(), 'sender': user?.displayName ?? user?.email, 'time': FieldValue.serverTimestamp()});
    msgC.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.roomName)),
      body: Column(children: [
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('rooms').doc(widget.roomId).collection('messages').orderBy('time').snapshots(),
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());
              return ListView(children: snap.data!.docs.map((d) {
                Map<String, dynamic> m = d.data() as Map<String, dynamic>;
                return ListTile(title: Text(m['sender'] ?? ''), subtitle: Text(m['text'] ?? ''));
              }).toList());
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(children: [Expanded(child: TextField(controller: msgC, decoration: const InputDecoration(hintText: 'Baith ke baat karo...'))), IconButton(onPressed: send, icon: const Icon(Icons.send))]),
        ),
      ]),
    );
  }
}