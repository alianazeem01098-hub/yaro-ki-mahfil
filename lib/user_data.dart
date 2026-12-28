import 'dart:io';
import 'package:flutter/material.dart';

// Ye ek hi jagah hai - yahan DP badlegi to sab jagah badlegi
class UserData {
  // Naam - sab jagah yahi dikhega
  static ValueNotifier<String> name = ValueNotifier("love kush");

  // DP - sab jagah yahi dikhegi
  // Shuru me koi DP nahi hai, isliye null hai
  static ValueNotifier<File?> dpFile = ValueNotifier(null);

  // DP badalne wala function
  static void setDP(File file) {
    dpFile.value = file;
  }

  // Naam badalne wala function
  static void setName(String n) {
    name.value = n;
  }
}

// Ye Widget har jagah DP dikhayega - Profile, Room, Chat - sab jagah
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
          // Agar DP nahi hai to ye emoji dikhega
          child: file == null
              ? Text("😎", style: TextStyle(fontSize: size * 0.5))
              : null,
        );
      },
    );
  }
}