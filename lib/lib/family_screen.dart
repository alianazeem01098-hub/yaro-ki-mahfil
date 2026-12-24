import 'package:flutter/material.dart';
class FamilyScreen extends StatelessWidget{
  @override Widget build(BuildContext c){
    return ListView(padding:EdgeInsets.all(16),children:[
      Row(children:[CircleAvatar(radius:30,child:Icon(Icons.person,size:30)),SizedBox(width:12),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('kanha',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),Text('Family ID 7767',style:TextStyle(color:Colors.white70))]),Spacer(),Text('👥 Members 1',style:TextStyle(color:Colors.white))]),
      SizedBox(height:16),Text('Members',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),
      SizedBox(height:10),Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:['love kush\nOwner','Empty','Empty','Empty'].map((e)=>Column(children:[CircleAvatar(radius:28,child:Icon(Icons.person)),SizedBox(height:4),Text(e,textAlign:TextAlign.center,style:TextStyle(color:Colors.white,fontSize:12))])).toList()),
      SizedBox(height:16),Container(padding:EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white10,borderRadius:BorderRadius.circular(12)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Family Chat',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),SizedBox(height:8),Text('love kush: Hello family!',style:TextStyle(color:Colors.white)),Text('System: Welcome to kanha family',style:TextStyle(color:Colors.white70))])),
      SizedBox(height:16),Container(padding:EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white10,borderRadius:BorderRadius.circular(12)),child:Row(children:[Icon(Icons.task,color:Colors.white),SizedBox(width:10),Expanded(child:Text('Daily Tasks\nComplete tasks, earn rewards',style:TextStyle(color:Colors.white))),Text('3/5 >',style:TextStyle(color:Colors.white))])),
    ]);
  }
}