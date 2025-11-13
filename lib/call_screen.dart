import 'package:calling_app/constants.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class CallScreen extends StatefulWidget {
  String callId;
  CallScreen({super.key, required this.callId});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  late String userId;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userId = DateTime.now().millisecondsSinceEpoch.toString();
    if (kDebugMode) {
      print("userid==$userId and call id ==${widget.callId}.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ZegoUIKitPrebuiltCall(
        appID: appContsnts.appid /*input your AppID*/,
        appSign: appContsnts.appSign /*input your AppSign*/,
        userID: userId,
        userName: "_user $userId",
        callID: widget.callId,
        config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
          /// support minimizing
          ..topMenuBar.isVisible = true
          ..topMenuBar.buttons = [
            ZegoCallMenuBarButtonName.minimizingButton,
            ZegoCallMenuBarButtonName.showMemberListButton,
            ZegoCallMenuBarButtonName.soundEffectButton,
          ],
        // ..avatarBuilder = customAvatarBuilder,
      ),
    );
  }
}
