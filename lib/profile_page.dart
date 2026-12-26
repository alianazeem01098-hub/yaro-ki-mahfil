import 'package:flutter/material.dart';
import 'app_design.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Profile', style: TextStyle(color: Colors.white))),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Naam: Yaar', style: AppDesign.title),
            SizedBox(height: 8),
            Text('ID: yaro_001', style: AppDesign.sub),
          ],
        ),
      ),
    );
  }
}