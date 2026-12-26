import 'package:flutter/material.dart';
import 'app_design.dart';
import 'profile_page.dart';

class MePage extends StatelessWidget {
  const MePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Me', style: TextStyle(color: Colors.white))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 50, backgroundColor: Colors.pink, child: Icon(Icons.person, size: 50, color: Colors.white)),
            const SizedBox(height: 12),
            const Text('Yaar', style: AppDesign.title),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage())),
              child: const Text('Profile Dekho'),
            ),
          ],
        ),
      ),
    );
  }
}