import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MomentsPage extends StatefulWidget {
  const MomentsPage({super.key});
  @override
  State<MomentsPage> createState() => _MomentsPageState();
}

class _MomentsPageState extends State<MomentsPage> {
  List<Map<String, dynamic>> moments = [
    {"title": "Meri Mahfil", "name": "love kush", "likes": 12, "liked": false, "image": ""},
    {"title": "Yaar Log", "name": "Ayesha", "likes": 25, "liked": false, "image": ""},
    {"title": "Night Party", "name": "Bilal", "likes": 8, "liked": false, "image": ""},
  ];

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final img = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (img == null) return;
    final titleCtrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Moment Post Karo"),
        content: TextField(controller: titleCtrl, decoration: const InputDecoration(hintText: "Kuch likho...