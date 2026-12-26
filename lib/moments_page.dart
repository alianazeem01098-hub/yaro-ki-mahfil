import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'app_design.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  List<String> moments = ['Moment 1', 'Moment 2', 'Moment 3', 'Moment 4', 'Moment 5', 'Moment 6'];

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    await picker.pickImage(source: ImageSource.gallery);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bg,
      appBar: AppBar(
        backgroundColor: AppDesign.bg,
        title: const Text('Moments', style: TextStyle(color: Colors.white)),
        actions: [IconButton(onPressed: _pickImage, icon: const Icon(Icons.add_a_photo, color: Colors.white))],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemCount: moments.length,
        itemBuilder: (context, i) {
          return Container(
            decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(16)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.image, size: 40, color: Colors.white70),
                const SizedBox(height: 8),
                Text(moments[i], style: const TextStyle(color: Colors.white)),
                Text('${(i + 1) * 12} likes', style: AppDesign.small(12)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppDesign.pink,
        onPressed: _pickImage,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}