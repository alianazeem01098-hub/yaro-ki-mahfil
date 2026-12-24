import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class RoomVoice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltLiveAudioRoom(
      appID: 542867046,
      appSign: 'PASTE_TERA_APPSIGN_YAHAN',
      userID: 'user_${DateTime.now().millisecondsSinceEpoch}',
      userName: 'Lucky',
      roomID: 'mahfil_room_1',
      config: ZegoUIKitPrebuiltLiveAudioRoomConfig(),
    );
  }
}