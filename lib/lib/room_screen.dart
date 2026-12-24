import 'package:flutter/material.dart';
import 'dart:async';
class RoomScreen extends StatefulWidget{State<RoomScreen> createState()=>_R();}
class _R extends State<RoomScreen>{
bool micMute=false; bool seatLock=false; int seats=8; Color bg=Color(0xFF2A0A4A);
int mySeat=-1;
String myDp='L'; String roomBgName='Purple';
List<Map> chats=[{'n':'Sana','t':'Hello everyone!','d':'S'}];
List<Map> gifters=[{'n':'Sana','g':1250,'d':'S'},{'n':'Rahul','g':850,'d':'R'},{'n':'Kanha','g':600,'d':'K'}];
List<String> gifts=['🎁','🌹','👑','💎','🚗','❤️'];
String bigGift=''; int pkSec=0; Timer? pkTimer; bool pkOn=false;
TextEditingController tc=TextEditingController();
void sendChat(){if(tc.text.isEmpty)return; setState((){chats.add({'n':'You','t':tc.text,'d':'L'}); tc.clear();});}
void sendGift(String g,String to){setState(()=>bigGift='$g  ->  $to'); Future.delayed(Duration(seconds:2),(){if(mounted)setState(()=>bigGift='');});}
void startPk(int min){pkTimer?.cancel(); setState((){pkSec=min*60; pkOn=true;}); pkTimer=Timer.periodic(Duration(seconds:1),(t){if(pkSec<=0){t.cancel(); setState(()=>pkOn=false);} else setState(()=>pkSec--);});}
void openSettings(){showModalBottomSheet(context:context,backgroundColor:Color(0xFF1A0B2E),builder:(c)=>Container(padding:EdgeInsets.all(16),child:Column(mainAxisSize:MainAxisSize.min,children:[
  Text('Room Settings',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),
  ListTile(leading:CircleAvatar(child:Text(myDp)),title:Text('DP Change',style:TextStyle(color:Colors.white)),trailing:Icon(Icons.edit,color:Colors.white),onTap:(){setState(()=>myDp=myDp=='L'?'K':'L'); Navigator.pop(context);}),
  ListTile(leading:Icon(Icons.wallpaper,color:Colors.white),title:Text('Background: $roomBgName',style:TextStyle(color:Colors.white)),onTap:(){setState((){bg=bg==Color(0xFF2A0A4A)?Colors.teal:Color(0xFF2A0A4A); roomBgName=bg==Colors.teal?'Teal':'Purple';}); Navigator.pop(context);}),
  ListTile(leading:Icon(Icons.lock,color:Colors.white),title:Text(seatLock?'Seat Unlock Karo':'Seat Lock Karo',style:TextStyle(color:Colors.white)),onTap:(){setState(()=>seatLock=!seatLock); Navigator.pop(context);}),
  ListTile(leading:Icon(Icons.event_seat,color:Colors.white),title:Text('Seats: $seats  - Kam / Jada',style:TextStyle(color:Colors.white)),onTap:(){setState(()=>seats=seats==8?4:8); Navigator.pop(context);}),
  ListTile(leading:Icon(Icons.block,color:Colors.red),title:Text('User Block Karo',style:TextStyle(color:Colors.white)),onTap:(){Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('User Blocked')));}),
  ListTile(leading:Icon(Icons.exit_to_app,color:Colors.red),title:Text('Room se Nikalo / Kick',style:TextStyle(color:Colors.white)),onTap:(){Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('User Kicked')));}),
])));}
void openGifters(){showModalBottomSheet(context:context,backgroundColor:Color(0xFF1A0B2E),builder:(c)=>Container(padding:EdgeInsets.all(16),child:Column(mainAxisSize:MainAxisSize.min,children:[Text('Top Gifting List',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),...gifters.map((g)=>ListTile(leading:CircleAvatar(child:Text(g['d'])),title:Text(g['n'],style:TextStyle(color:Colors.white)),trailing:Text('${g['g']} 💎',style:TextStyle(color:Colors.amber))))])));}
void openGiftBox(){showModalBottomSheet(context:context,backgroundColor:Color(0xFF1A0B2E),builder:(c)=>Container(padding:EdgeInsets.all(16),child:Wrap(spacing:12,children:gifts.map((g)=>GestureDetector(onTap:(){Navigator.pop(context); sendGift(g,'Sana');},child:Container(padding:EdgeInsets.all(16),decoration:BoxDecoration(color:Colors.white12,borderRadius:BorderRadius.circular(12)),child:Text(g,style:TextStyle(fontSize:30))))).toList())));}
@override Widget build(BuildContext c){
return Scaffold(backgroundColor:bg,body:Column(children:[
Padding(padding:EdgeInsets.all(12),child:Row(children:[
  GestureDetector(onTap:openSettings,child:CircleAvatar(radius:26,backgroundColor:Colors.amber,child:Text(myDp,style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)))),
  SizedBox(width:8),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Mahfil Room',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),Text('ID: 88210',style:TextStyle(color:Colors.white70))]),
  Spacer(),
  GestureDetector(onTap:openGifters,child:Row(children:gifters.take(3).map((g)=>Padding(padding:EdgeInsets.only(left:4),child:CircleAvatar(radius:16,backgroundColor:Colors.pink,child:Text(g['d'],style:TextStyle(color:Colors.white))))).toList())),
])),
if(pkOn) Container(padding:EdgeInsets.all(8),margin:EdgeInsets.symmetric(horizontal:12),decoration:BoxDecoration(color:Colors.red,borderRadius:BorderRadius.circular(10)),child:Row(mainAxisAlignment:MainAxisAlignment.center,children:[Text('PK LIVE  ${pkSec~/60}:${(pkSec%60).toString().padLeft(2,'0')}',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),SizedBox(width:10),GestureDetector(onTap:(){pkTimer?.cancel(); setState(()=>pkOn=false);},child:Text('STOP',style:TextStyle(color:Colors.white))) ])),
Padding(padding:EdgeInsets.all(12),child:Row(children:[TextButton(onPressed:()=>startPk(10),child:Text('PK 10 Min',style:TextStyle(color:Colors.white))),TextButton(onPressed:()=>startPk(4),child:Text('PK 4 Min',style:TextStyle(color:Colors.white))),TextButton(onPressed:()=>startPk(6),child:Text('PK 6 Min',style:TextStyle(color:Colors.white)))])),
Wrap(spacing:12,runSpacing:12,children:List.generate(seats,(i)=>GestureDetector(onTap:(){if(seatLock&&i!=0)return; setState(()=>mySeat=mySeat==i?-1:i);},child:Column(children:[CircleAvatar(radius:28,backgroundColor:mySeat==i?Colors.green:i==0?Colors.amber:Colors.white24,child:mySeat==i?Text(myDp,style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:20)):Icon(Icons.person,color:Colors.white)),Text(mySeat==i?'You':i==0?'Host':'${i+1} ${seatLock?'🔒':'Empty'}',style:TextStyle(color:Colors.white))])))),
if(bigGift.isNotEmpty) Container(padding:EdgeInsets.all(16),child:Text(bigGift,style:TextStyle(fontSize:32,color:Colors.white))),
Expanded(child:ListView(children:chats.map((m)=>ListTile(leading:CircleAvatar(child:Text(m['d'])),title:Text(m['n'],style:TextStyle(color:Colors.amber,fontSize:12)),subtitle:Text(m['t'],style:TextStyle(color:Colors.white)))).toList())),
Padding(padding:EdgeInsets.all(8),child:Row(children:[Expanded(child:TextField(controller:tc,decoration:InputDecoration(hintText:'Say something...',hintStyle:TextStyle(color:Colors.white54),filled:true,fillColor:Colors.white12,border:OutlineInputBorder(borderRadius:BorderRadius.circular(20),borderSide:BorderSide.none)))),IconButton(onPressed:sendChat,icon:Icon(Icons.send,color:Colors.white)) ])),
Padding(padding:EdgeInsets.only(bottom:12),child:Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
  _btn(Icons.mic,micMute?'Mute':'Mic',(){setState(()=>micMute=!micMute);}),
  _btn(Icons.card_giftcard,'Gift',openGiftBox),
  _btn(Icons.emoji_emotions,'Emoji',(){sendChat();}),
  _btn(Icons.chat,'Chat',(){sendChat();}),
  _btn(Icons.settings,'Setting',openSettings),
])),
]));}
Widget _btn(IconData ic,String l,VoidCallback f){return GestureDetector(onTap:f,child:Column(children:[CircleAvatar(backgroundColor:Colors.white12,child:Icon(ic,color:Colors.white)),SizedBox(height:4),Text(l,style:TextStyle(color:Colors.white,fontSize:11))]));}
}