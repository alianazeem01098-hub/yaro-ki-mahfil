import 'package:flutter/material.dart';
import 'app_design.dart';

class FamilyDetailPage extends StatelessWidget {
  final String name;
  const FamilyDetailPage({super.key, required this.name});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: Text(name, style: const TextStyle(color: Colors.white))),
      body: const Center(child: Text('Family Members yahan dikhenge', style: AppDesign.sub)),
    );
  }
}