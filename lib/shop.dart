import 'package:flutter/material.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Transparent background - peeche ka dikhega
          Container(color: Colors.transparent),

          // Wahi wala panther - transparent
          Center(
            child: Image.asset(
              "assets/panther_transparent.png",
              height: 280,
              width: 280,
              fit: BoxFit.contain,
            ),
          ),

          // Shop ka text
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "SHOP",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}