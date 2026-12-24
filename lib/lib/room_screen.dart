import 'package:flutter/material.dart';
class RoomScreen extends StatelessWidget{
  @override Widget build(BuildContext c){
    return Column(children:[
      Container(padding:EdgeInsets.all(16),child:Row(children:[Icon(Icons.arrow_back,color:Colors.white),SizedBox(width:10),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Mahfil Room',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:18)),Text('ID 88210',style:TextStyle(color:Colors.white70))]),Spacer(),Text('👥 1.2k',style:TextStyle(color:Colors.white))])),
      Expanded(child:GridView.count(crossAxisCount:4,padding:EdgeInsets.all(16),children:List.generate(8,(x)=>Column(children:[CircleAvatar(radius:28,backgroundColor:x==0?Colors.amber:Colors.white24,child:Icon(Icons.person,color:Colors.white)),Text(x==0?'Host':'${x+1}\nEmpty',textAlign:TextAlign.center,style:TextStyle(color:Colors.white))])))),
      Container(padding:EdgeInsets.all(12),color:Colors.black26,child:Column(children:[Container(padding:EdgeInsets.all(10),decoration:BoxDecoration(color:Colors.white10,borderRadius:BorderRadius.circular(10)),child:Row(children:[CircleAvatar(child:Icon(Icons.person,size:16)),SizedBox(width:8),Expanded(child:Text('Sana: Hello everyone!',style:TextStyle(color:Colors.white)))])),SizedBox(height:10),Row(children:[Expanded(child:Container(padding:EdgeInsets.symmetric(horizontal:12),decoration:BoxDecoration(color:Colors.white12,borderRadius:BorderRadius.circular(20)),child:TextField(decoration:InputDecoration(hintText:'Say something...',hintStyle:TextStyle(color:Colors.white54),border:InputBorder.none)))),SizedBox(width:8),Icon(Icons.mic,color:Colors.white),SizedBox(width:8),Icon(Icons.card_giftcard,color:Colors.white)])])),
    ]);
  }
}