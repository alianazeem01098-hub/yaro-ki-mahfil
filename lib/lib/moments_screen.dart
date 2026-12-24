import 'package:flutter/material.dart';
class MomentsScreen extends StatelessWidget{
  @override Widget build(BuildContext c){
    return ListView(padding:EdgeInsets.all(16),children:[
      Row(children:[CircleAvatar(child:Icon(Icons.person)),SizedBox(width:10),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('love kush',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),Text('ID 20007 • 2h',style:TextStyle(color:Colors.white70))])]),
      SizedBox(height:10),Text('Good vibes only ✨',style:TextStyle(color:Colors.white)),
      SizedBox(height:10),Container(height:180,decoration:BoxDecoration(color:Colors.purpleAccent,borderRadius:BorderRadius.circular(16)),child:Center(child:Text('🌅 Mahfil Night',style:TextStyle(fontSize:24)))),
      SizedBox(height:10),Row(children:[Text('❤️ 128',style:TextStyle(color:Colors.white)),SizedBox(width:16),Text('💬 24',style:TextStyle(color:Colors.white))]),
      SizedBox(height:20),
      Row(children:[CircleAvatar(child:Icon(Icons.person)),SizedBox(width:10),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Sana',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),Text('ID 10234 • 5h',style:TextStyle(color:Colors.white70))])]),
      SizedBox(height:10),Text('Mahfil night was amazing!',style:TextStyle(color:Colors.white)),
      SizedBox(height:10),Container(height:120,decoration:BoxDecoration(color:Colors.indigo,borderRadius:BorderRadius.circular(16)),child:Center(child:Text('🌙',style:TextStyle(fontSize:40)))),
      SizedBox(height:10),Row(children:[Text('❤️ 86',style:TextStyle(color:Colors.white)),SizedBox(width:16),Text('💬 12',style:TextStyle(color:Colors.white))]),
    ]);
  }
}