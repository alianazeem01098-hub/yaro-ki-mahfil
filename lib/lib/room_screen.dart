import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget{
List<Map> rooms=[
 {'name':'Mahfil Room','id':'88210','owner':'love kush','online':12},
 {'name':'Music Adda','id':'88211','owner':'Sana','online':8},
 {'name':'Shayari Night','id':'88212','owner':'Rahul','online':5},
];
@override Widget build(BuildContext c){
return SingleChildScrollView(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Padding(padding:EdgeInsets.all(16),child:Row(children:[CircleAvatar(radius:28,backgroundColor:Colors.amber,child:Text('L',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold))),SizedBox(width:12),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('love kush',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),Text('ID: 20007',style:TextStyle(color:Colors.white70))]),Spacer(),Icon(Icons.search,color:Colors.white),SizedBox(width:12),Icon(Icons.notifications,color:Colors.white)])),
Padding(padding:EdgeInsets.symmetric(horizontal:16),child:Text('Live Rooms',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold))),
SizedBox(height:12),
SizedBox(height:160,child:ListView(scrollDirection:Axis.horizontal,children:[
  _liveCard('Mahfil Room','Live • 128',Colors.pink),
  _liveCard('Music Adda','Live • 86',Colors.purple),
  _liveCard('Shayari Night','Live • 54',Colors.teal),
])),
Padding(padding:EdgeInsets.all(16),child:Text('Sabke Room - Kisi ke bhi Room me Jao',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold))),
...rooms.map((r)=>Container(margin:EdgeInsets.symmetric(horizontal:16,vertical:6),padding:EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white12,borderRadius:BorderRadius.circular(14)),child:Row(children:[
  CircleAvatar(radius:26,backgroundColor:Colors.amber,child:Text(r['owner'][0],style:TextStyle(fontWeight:FontWeight.bold))),
  SizedBox(width:12),
  Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(r['name'],style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.bold)),Text('Host: ${r['owner']} • ID: ${r['id']} • ${r['online']} online',style:TextStyle(color:Colors.white70,fontSize:12))])),
  ElevatedButton(onPressed:(){Navigator.push(c,MaterialPageRoute(builder:(_)=>Scaffold(appBar:AppBar(title:Text(r['name']),backgroundColor:Color(0xFF2A0A4A)),body:Center(child:Text('Room ${r['id']} me aa gaye!',style:TextStyle(color:Colors.white))))));},child:Text('Join')),
]))).toList(),
Padding(padding:EdgeInsets.all(16),child:Text('Moments',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold))),
Container(margin:EdgeInsets.symmetric(horizontal:16),padding:EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white12,borderRadius:BorderRadius.circular(14)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[CircleAvatar(child:Text('S')),SizedBox(width:8),Text('Sana',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold))]),SizedBox(height:8),Text('Mahfil Night was amazing!',style:TextStyle(color:Colors.white)),SizedBox(height:8),Row(children:[Icon(Icons.favorite,color:Colors.red),Text(' 128',style:TextStyle(color:Colors.white)),SizedBox(width:16),Icon(Icons.comment,color:Colors.white),Text(' 24',style:TextStyle(color:Colors.white))])])),
SizedBox(height:20),
]));}
Widget _liveCard(String t,String s,Color col){return Container(width:200,margin:EdgeInsets.only(left:16),padding:EdgeInsets.all(14),decoration:BoxDecoration(color:col,borderRadius:BorderRadius.circular(16)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Container(padding:EdgeInsets.symmetric(horizontal:8,vertical:4),decoration:BoxDecoration(color:Colors.red,borderRadius:BorderRadius.circular(10)),child:Text('LIVE',style:TextStyle(color:Colors.white,fontSize:12,fontWeight:FontWeight.bold))),Spacer(),Text(t,style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),Text(s,style:TextStyle(color:Colors.white70)) ]));}
}