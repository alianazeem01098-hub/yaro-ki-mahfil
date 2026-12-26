import 'package:flutter/material.dart';
import 'app_design.dart';

class MomentsPage extends StatelessWidget {
  const MomentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(backgroundColor: AppDesign.bg, title: const Text('Moments', style: TextStyle(color: Colors.white))),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemCount: 6,
        itemBuilder: (context, i) {
          return Container(
            decoration: BoxDecoration(color: AppDesign.card, borderRadius: BorderRadius.circular(16)),
            child: Center(child: Text('Moment ${i + 1}', style: const TextStyle(color: Colors.white))),
          );
        },
      ),
    );
  }
}