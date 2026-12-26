import 'package:flutter/material.dart';
import 'app_design.dart';

class LivePage extends StatelessWidget {
  const LivePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Live', style: TextStyle(color: Colors.white))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(color: AppDesign.card, borderRadius: BorderRadius.circular(16)),
            child: const Center(child: Text('LIVE - Yaar bol raha hai', style: TextStyle(color: Colors.white, fontSize: 18))),
          ),
          const SizedBox(height: 12),
          const Text('Aur Live wale', style: AppDesign.title),
        ],
      ),
    );
  }
}