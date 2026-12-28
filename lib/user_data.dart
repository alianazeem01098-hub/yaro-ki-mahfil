import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserData {
  static ValueNotifier<String> name = ValueNotifier("love kush");
  static ValueNotifier<File?> dpFile = ValueNotifier(null);

  static void setDP(File file) {
    dpFile.value = file;
  }

  static void setName(String n) {
    name.value = n;
  }

  // App khulte hi Profile wali DP ko har jagah ke liye load karo
  static Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    String dp = p.getString("my_profile_dp") ?? "";
    String n = p.getString("my_profile_name") ?? "love kush";
    if (dp.isNotEmpty) {
      dpFile.value = File(dp);
    }
    name.value = n;
  }
}

class UserDP extends StatelessWidget {
  final double size;
  const UserDP({super.key, this.size = 50});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<File?>(
      valueListenable: UserData.dpFile,
      builder: (context, file, _) {
        return CircleAvatar(
          radius: size / 2,
          backgroundColor: const Color(0xFFFFD700),
          backgroundImage: file != null ? FileImage(file) : null,
          child: file == null ? Text("😎", style: TextStyle(fontSize: size * 0.5)) : null,
        );
      },
    );
  }
}