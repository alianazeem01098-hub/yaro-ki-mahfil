import 'package:flutter/material.dart';
void main(){runApp(MaterialApp(home: Home(),debugShowCheckedModeBanner:false));}
class Home extends StatelessWidget{
  @override Widget build(BuildContext c){
    return Scaffold(
      backgroundColor: Color(0xFF1A0B2E),
      appBar: AppBar(title: Text('Yaro Ki Mahfil'), backgroundColor: Colors.purple),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('🎉', style: TextStyle(fontSize: 80)),
        SizedBox(height: 20),
        Text('Yaro Ki Mahfil', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        Text('Doston ke liye apni jagah', style: TextStyle(color: Colors.white70, fontSize: 18)),
        SizedBox(height: 30),
        ElevatedButton(onPressed: (){}, child: Text('Mahfil Shuru Karo')),
      ])),
    );
  }
}