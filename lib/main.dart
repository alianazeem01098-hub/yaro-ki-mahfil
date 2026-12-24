import 'package:flutter/material.dart';
import 'lib/home_screen.dart';
import 'lib/room_screen.dart';
import 'lib/family_screen.dart';
import 'lib/moments_screen.dart';
import 'lib/profile_screen.dart';
void main(){runApp(MaterialApp(home: MainApp(),debugShowCheckedModeBanner:false,theme: ThemeData(scaffoldBackgroundColor: Color(0xFF2A0A4A))));}
class MainApp extends StatefulWidget{State<MainApp> createState()=>_M();}
class _M extends State<MainApp>{
int i=0;
@override Widget build(BuildContext c){
  List<Widget> pages=[HomeScreen(),RoomScreen(),FamilyScreen(),MomentsScreen(),ProfileScreen()];
  return Scaffold(body:SafeArea(child:pages[i]),bottomNavigationBar:BottomNavigationBar(currentIndex:i,onTap:(v)=>setState(()=>i=v),backgroundColor:Color(0xFF1A0B2E),selectedItemColor:Colors.white,unselectedItemColor:Colors.white54,type:BottomNavigationBarType.fixed,items:[
    BottomNavigationBarItem(icon:Icon(Icons.home),label:'Home'),
    BottomNavigationBarItem(icon:Icon(Icons.mic),label:'Room'),
    BottomNavigationBarItem(icon:Icon(Icons.group),label:'Family'),
    BottomNavigationBarItem(icon:Icon(Icons.photo),label:'Moments'),
    BottomNavigationBarItem(icon:Icon(Icons.person),label:'Profile'),
  ]));
}
}