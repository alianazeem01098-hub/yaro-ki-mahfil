import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';

class RoomVoice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltLiveAudioRoom(
      appID: 542867046,
      appSign: '030e8cf7dbc674f8377c943f3c43a20b29aff8a02a4a0aba7d9a6bb3c60654c1',
      userID: 'user_${DateTime.now().millisecondsSinceEpoch}',
      userName: 'Lucky',
      roomID: 'mahfil_room_1',
      config: ZegoUIKitPrebuiltLiveAudioRoomConfig(),
    );
  }
}