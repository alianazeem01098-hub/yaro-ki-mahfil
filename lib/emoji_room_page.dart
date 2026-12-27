import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class EmojiRoomPage extends StatefulWidget {
  final String roomID;
  const EmojiRoomPage({super.key, required this.roomID});
  @override
  State<EmojiRoomPage> createState() => _EmojiRoomPageState();
}

class _EmojiRoomPageState extends State<EmojiRoomPage> with SingleTickerProviderStateMixin {
  String? seatEmoji; String? flyingGift; String? bigGift;
  int coins = 100; bool micOn = true;
  List<Map<String,String>> chats = [{"dp":"Y","msg":"Hello Yaaro! Mahfil shuru 🔥"},{"dp":"A","msg":"Hi Yaar, kaisa hai?"}];
  TextEditingController chatCtrl = TextEditingController();
  late AnimationController _dance;
  int pkSeconds = 0; Timer? pkTimer; bool pkOn = false;

  final List<String> emojis = ["😂","🤣","😭","😢","😍","😘","😡","😤","🥳","😎","🤪","😜","😇","😈","🥰","😋","🤩","😴","🤯","😱","👏","🙏","💪","🔥","❤️","💔","🌹","👑","🎉","🎊","💃","🕺","🐒","🐶","🐱","🦁","🐼","👻","💀","🤖","😹","😻","😸","😺","🙈","🙉","🙊","🐥","🦄","🌈"];
  List<Map<String,dynamic>> get gifts {
    List<String> gE = ["❤️","🌹","☕","🍫","🧸","🎤","💍","👑","🏎️","✈️","🚀","🏰","🦁","🐼","🦄","💎","🍕","🍔","🍩","🎂","🌸","🌷","💐","🎁","🎀","🧁","🍦","🍓","🍇","🥂","🍾","🎸","🎹","🎻","🥁","🎷","🎺","🎮","🕹️","🎲","🪙","💰","💵","🏆","🥇","🥈","🥉","⭐","🌟","✨","💫","☀️","🌙","⚡","🔥","💧","❄️","🌈","🦋","🐝","🐞","🦀","🐙","🦑","🐳","🦈","🐬","🦖","🦕","🐲","🦅","🦉","🦚","🦜","🐘","🦒","🦓","🦘","🐪","🦙","🐑","🐐","🐄","🐖","🐓","🐣","🦔","🐿️","🦥","🦦","🦨","🦡","🐾","🍀","🌿","🌵","🌴","🍁","🍂","🍃","🌻","🌼","🌺","🥀","🌾","🪴","🌱","🍄","🌰","🥜","🌰","🍎","🍊","🍋","🍉","🍌","🍍","🥭","🍑","🍒","🫐","🥝","🥥","🥑","🥦","🥕","🌽","🌶️","🫑","🥒","🥬","🫒","🧄","🧅","🥔","🍠","🥐","🥖","🫓","🥨","🥯","🥞","🧇","🧀","🍖","🍗","🥩","🥓","🍔","🍟","🌭","🍕","🥪","🌮","🌯","🫔","🥙","🧆","🥗","🍿","🧈","🧂","🥫","🍱","🍘","🍙","🍚","🍛","🍜","🍝","🍠","🍢","🍣","🍤","🍥","🥮","🍡","🥟","🥠","🥡","🦪","🍦","🍧","🍨","🍩","🍪","🎂","🍰","🧁","🥧","🍫","🍬","🍭","🍮","🍯","🍼","🥛","☕","🫖","🍵","🍶","🥤","🧋","🍺","🍻","🥂","🍷","🥃","🍸","🍹","🧉","🍾","🧊","🥄","🍴","🍽️","🥢","🧹","🧺","🧻","🪣","🧴","🛁","🧷","🧸","🎈","🎀"];
    return List.generate(200, (i) => {"e": gE[i % gE.length], "n": "Gift ${i+1}", "p": [1,5,10,20,50,100,150,200,500,1000,1500,2500,5000,10000][i % 14]});
  }

  @override
  void initState() { super.initState(); _dance = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true); _load(); }
  @override
  void dispose() { _dance.dispose(); pkTimer?.cancel(); chatCtrl.dispose(); super.dispose(); }
  Future<void> _load() async { final p = await SharedPreferences.getInstance(); coins = int.tryParse(p.getString("my_coins") ?? "100") ?? 100; if(mounted) setState((){}); }
  Future<void> _save() async { final p = await SharedPreferences.getInstance(); await p.setString("my_coins", coins.toString()); }

  void showEmoji(String e) async { setState((){ seatEmoji = e; }); await Future.delayed(const Duration(seconds: 3)); if(mounted) setState((){ seatEmoji = null; }); if(mounted) Navigator.pop(context); }
  void sendChat() { if(chatCtrl.text.trim().isEmpty) return; setState((){ chats.add({"dp":"Y","msg":chatCtrl.text.trim()}); chatCtrl.clear(); }); Navigator.pop(context); }
  void startPK(int min) { pkTimer?.cancel(); setState((){ pkOn = true; pkSeconds = min*60; }); Navigator.pop(context); pkTimer = Timer.periodic(const Duration(seconds: 1), (t){ if(pkSeconds<=0){ t.cancel(); if(mounted) setState((){ pkOn=false; }); } else if(mounted) setState(()=>pkSeconds--); }); }
  String pkTime() { return "${(pkSeconds~/60).toString().padLeft(2,'0')}:${(pkSeconds%60).toString().padLeft(2,'0')}"; }

  void openPanel(String type) {
    showModalBottomSheet(context: context, backgroundColor: const Color(0xFF1A0B30), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), isScrollControlled: true,
      builder: (_) {
        if(type=="chat") return Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom), child: SizedBox(height: 220, child: Column(children: [const Padding(padding: EdgeInsets.all(12), child: Text("💬 Chat Likho", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), Padding(padding: const EdgeInsets.all(12), child: Row(children: [Expanded(child: TextField(controller: chatCtrl, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: "Kuch likho...", hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))))), const SizedBox(width: 8), GestureDetector(onTap: sendChat, child: Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle), child: const Icon(Icons.send, color: Colors.black)))]))])) );
        if(type=="pk") return SizedBox(height: 280, child: Column(children: [const Padding(padding: EdgeInsets.all(14), child: Text("⚔️ PK Timer Chuno", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17))), for(var m in [10,20,40,60]) Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5), child: GestureDetector(onTap: ()=>startPK(m), child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)), child: Center(child: Text("⚔️ $m Minute PK", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))))]));
        if(type=="emoji") return SizedBox(height: 380, child: Column(children: [const Padding(padding: EdgeInsets.all(12), child: Text("50 Emoji 💃", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), Expanded(child: GridView.builder(padding: const EdgeInsets.all(12), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 10, crossAxisSpacing: 10), itemCount: emojis.length, itemBuilder: (_, i) => GestureDetector(onTap: ()=>showEmoji(emojis[i]), child: Container(decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)), child: Center(child: Text(emojis[i], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none)))))))]));
        // gift
        return SizedBox(height: 450, child: Column(children: [Padding(padding: const EdgeInsets.all(12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("🎁 200 Gift", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text("$coins 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold))])), Expanded(child: GridView.builder(padding: const EdgeInsets.all(12), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.8), itemCount: gifts.length, itemBuilder: (_, i){ var g=gifts[i]; return GestureDetector(onTap: () async { if(coins < (g["p"] as int)){ ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coin khatam!"))); return; } setState(()=>coins-=(g["p"] as int)); await _save(); Navigator.pop(context); if((g["p"] as int)>=1000){ setState(()=>bigGift=g["e"]); await Future.delayed(const Duration(seconds: 3)); if(mounted) setState(()=>bigGift=null); } else { setState(()=>flyingGift=g["e"]); await Future.delayed(const Duration(seconds: 2)); if(mounted) setState(()=>flyingGift=null); } }, child: Container(decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(g["e"], style: const TextStyle(fontSize: 32, decoration: TextDecoration.none)), Text(g["n"], style: const TextStyle(color: Colors.white, fontSize: 10, decoration: TextDecoration.none)), Text("${g["p"]} 🪙", style: const TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold, decoration: TextDecoration.none))]))); }))])) );
      });
  }

  Widget bottomBtn(String icon, String label, VoidCallback onTap, {bool active=false}) {
    return Expanded(child: GestureDetector(onTap: onTap, child: Column(children: [Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: active ? const Color(0xFFFFD700) : Colors.white10, shape: BoxShape.circle), child: Text(icon, style: const TextStyle(fontSize: 20, decoration: TextDecoration.none))), const SizedBox(height: 2), Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, decoration: TextDecoration.none))])));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      ZegoUIKitPrebuiltLiveAudioRoom(appID: 542867046, appSign: "030e8cf7dbc674f8377c943f3c43a20b29aff8a02a4a0aba7d9a6bb3c60654c1", userID: "user_${DateTime.now().millisecondsSinceEpoch}", userName: "Yaar", roomID: widget.roomID, config: ZegoUIKitPrebuiltLiveAudioRoomConfig()),

      // PK TIMER UPAR
      if(pkOn) Positioned(top: 60, left: 0, right: 0, child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)), child: Text("⚔️ PK LIVE  •  $coins 🪙  •  ${pkTime()}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: TextDecoration.none))))),

      // CHAT BEECH ME - DP + CHAT
      Positioned(left: 12, right: 12, top: MediaQuery.of(context).size.height*0.52, child: SizedBox(height: 130, child: ListView.builder(itemCount: chats.length, itemBuilder: (_, i){ var c=chats[i]; return Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [CircleAvatar(radius: 16, backgroundColor: const Color(0xFFFFD700), child: Text(c["dp"]!, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, decoration: TextDecoration.none))), const SizedBox(width: 8), Flexible(child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(15)), child: Text(c["msg"]!, style: const TextStyle(color: Colors.white, fontSize: 13, decoration: TextDecoration.none))))])); }))),

      // SEAT EMOJI
      if(seatEmoji!=null) Positioned(top: MediaQuery.of(context).size.height*0.24, left: 0, right: 0, child: Center(child: AnimatedBuilder(animation: _dance, builder: (_, child){ double t=_dance.value; return Transform.translate(offset: Offset(sin(t*6.28)*8, -sin(t*3.14)*12), child: Transform.rotate(angle: sin(t*6.28)*0.2, child: child)); }, child: Text(seatEmoji!, style: const TextStyle(fontSize: 95, decoration: TextDecoration.none, shadows: [Shadow(color: Colors.black45, blurRadius: 10)]))))),
      if(flyingGift!=null) Positioned(bottom: 120, left: 0, right: 0, child: Center(child: TweenAnimationBuilder(tween: Tween<double>(begin: 0, end: 1), duration: const Duration(seconds: 2), builder: (_, double v, __) => Transform.translate(offset: Offset(0, -v*250), child: Text(flyingGift!, style: const TextStyle(fontSize: 60, decoration: TextDecoration.none)))))),
      if(bigGift!=null) Positioned.fill(child: Container(color: Colors.black54, child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(bigGift!, style: const TextStyle(fontSize: 150, decoration: TextDecoration.none)), const Text("🎉 MEGA GIFT! 🎉", style: TextStyle(color: Color(0xFFFFD700), fontSize: 28, fontWeight: FontWeight.bold, decoration: TextDecoration.none))])))),

      // NEECHE 5 CHOTE ICON
      Positioned(left: 10, right: 10, bottom: 14, child: Container(padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6), decoration: BoxDecoration(color: Colors.black.withOpacity(0.75), borderRadius: BorderRadius.circular(30)), child: Row(children: [
        bottomBtn("💬","Chat", ()=>openPanel("chat")),
        bottomBtn(micOn?"🎤":"🔇","Mic", ()=>setState(()=>micOn=!micOn), active: !micOn),
        bottomBtn("😂","Emoji", ()=>openPanel("emoji")),
        bottomBtn("🎁","Gift", ()=>openPanel("gift")),
        bottomBtn("⚔️","PK", ()=>openPanel("pk"), active: pkOn),
      ]))),
    ]);
  }
}