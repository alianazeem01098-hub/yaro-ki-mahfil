import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget{
  final rooms=[
    {'t':'Mahfil Room','h':'Host: Ahmed • 1.2k','c':Colors.purple,'e':'🎤'},
    {'t':'Music Adda','h':'Host: Sana • 856','c':Colors.teal,'e':'🎵'},
    {'t':'Yaro Wali Baat','h':'Host: Rohit • 532','c':Colors.pink,'e':'😊'},
    {'t':'Gaming Zone','h':'Host: King • 320','c':Colors.orange,'e':'🎮'},
  ];
  @override Widget build(BuildContext c){
    return ListView(padding: EdgeInsets.all(16),children:[
      Row(children:[Icon(Icons.workspace_premium,color:Colors.amber,size:32),SizedBox(width:8),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Yaro Ki Mahfil',style:TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),Text('Live, Talk, Enjoy Together',style:TextStyle(color:Colors.white70))]),Spacer(),Icon(Icons.notifications_outlined,color:Colors.white)]),
      SizedBox(height:16),
      Container(padding:EdgeInsets.symmetric(horizontal:12),decoration:BoxDecoration(color:Colors.white12,borderRadius:BorderRadius.circular(12)),child:TextField(decoration:InputDecoration(hintText:'Search rooms, users...',hintStyle:TextStyle(color:Colors.white54),border:InputBorder.none,icon:Icon(Icons.search,color:Colors.white54)))),
      SizedBox(height:16),
      Text('Live Rooms',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),
      SizedBox(height:12),
      ...rooms.map((r)=>Container(margin:EdgeInsets.only(bottom:12),padding:EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white10,borderRadius:BorderRadius.circular(16)),child:Row(children:[CircleAvatar(backgroundColor:r['c'] as Color,radius:26,child:Text(r['e'] as String,style:TextStyle(fontSize:22))),SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Text(r['t'] as String,style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),SizedBox(width:6),Container(padding:EdgeInsets.symmetric(horizontal:6,vertical:2),decoration:BoxDecoration(color:Colors.red,borderRadius:BorderRadius.circular(6)),child:Text('LIVE',style:TextStyle(color:Colors.white,fontSize:10)))]),Text(r['h'] as String,style:TextStyle(color:Colors.white70))])),Icon(Icons.favorite,color:Colors.pink)]))).toList(),
    ]);
  }
}