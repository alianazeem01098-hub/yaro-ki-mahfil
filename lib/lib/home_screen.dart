import 'package:flutter/material.dart';
import 'room_screen.dart';
class HomeScreen extends StatelessWidget{
final rooms=[
 {'t':'Mahfil Room','h':'Host: Ahmed • 1.2k','c':Colors.purple,'e':'🎤'},
 {'t':'Music Adda','h':'Host: Sana • 856','c':Colors.teal,'e':'🎵'},
 {'t':'Yaro Wali Baat','h':'Host: Rohit • 532','c':Colors.pink,'e':'💬'},
 {'t':'Late Night Talk','h':'Host: Kanha • 2.1k','c':Colors.orange,'e':'🌙'},
];
final allRooms=[
 {'t':'Sana ka Room','h':'Host: Sana • 856 • Music','c':Colors.pink,'e':'🎵'},
 {'t':'Rahul ka Room','h':'Host: Rahul • 432 • Baat','c':Colors.blue,'e':'💬'},
 {'t':'Kanha ka Room','h':'Host: Kanha • 2.1k • Masti','c':Colors.orange,'e':'🎤'},
 {'t':'Ahmed ka Room','h':'Host: Ahmed • 1.2k • Shayari','c':Colors.purple,'e':'🌙'},
 {'t':'Rohit ka Room','h':'Host: Rohit • 532 • Game','c':Colors.teal,'e':'🎮'},
];
@override Widget build(BuildContext c){
return Scaffold(backgroundColor:Color(0xFF2A0A4A),body:ListView(padding:EdgeInsets.all(16),children:[
Row(children:[CircleAvatar(radius:24,backgroundColor:Colors.amber,child:Text('L',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold))),SizedBox(width:10),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Namaste, Yaaro!',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),Text('Aaj kahan mehfil jamaye?',style:TextStyle(color:Colors.white70))]),Spacer(),Icon(Icons.notifications,color:Colors.white)]),
SizedBox(height:16),
Container(padding:EdgeInsets.all(16),decoration:BoxDecoration(color:Colors.white12,borderRadius:BorderRadius.circular(16)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Apna Room Banao',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),SizedBox(height:8),ElevatedButton(onPressed:(){Navigator.push(c,MaterialPageRoute(builder:(_)=>RoomScreen()));},child:Text('Room Banao +'))])),
SizedBox(height:20),
Text('Live Rooms',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),
SizedBox(height:10),
...rooms.map((r)=>Card(color:Colors.white10,child:ListTile(leading:CircleAvatar(backgroundColor:r['c'] as Color,child:Text(r['e'] as String)),title:Text(r['t'] as String,style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),subtitle:Text(r['h'] as String,style:TextStyle(color:Colors.white70)),trailing:ElevatedButton(onPressed:(){Navigator.push(c,MaterialPageRoute(builder:(_)=>RoomScreen()));},child:Text('Join'))))).toList(),
SizedBox(height:20),
Text('Sabke Room - Kisi ke bhi Room me Jao',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),
Text('Neeche se kisi ka bhi Room chuno',style:TextStyle(color:Colors.white70)),
SizedBox(height:10),
...allRooms.map((r)=>Card(color:Colors.white10,child:ListTile(leading:CircleAvatar(backgroundColor:r['c'] as Color,child:Text(r['e'] as String)),title:Text(r['t'] as String,style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),subtitle:Text(r['h'] as String,style:TextStyle(color:Colors.white70)),trailing:ElevatedButton(onPressed:(){Navigator.push(c,MaterialPageRoute(builder:(_)=>RoomScreen()));},child:Text('Join'))))).toList(),
]));}
}