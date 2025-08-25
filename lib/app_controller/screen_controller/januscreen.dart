// //import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// //import 'package:flutter_callkeep/flutter_callkeep.dart';
// import 'package:flutter_foreground_task/flutter_foreground_task.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:janus_client/janus_client.dart';
// import 'screeselcting.dart';

// class JanusScreenSharing extends StatefulWidget {
//   final int roomId;
//   final String username;
//   final String serverUrl;
//   final bool isPublisher;

//   const JanusScreenSharing({
//     super.key,
//     required this.isPublisher,
//     required this.username,
//     required this.serverUrl,
//     required this.roomId,
//   });

//   @override
//   State<JanusScreenSharing> createState() => _JanusScreenSharingState();
// }

// class _JanusScreenSharingState extends State<JanusScreenSharing> {
//   WebSocketJanusTransport? websocketTransport;
//   JanusClient? client;
//   JanusSession? session;
//   JanusVideoRoomPlugin? videoRoomPlugin;
//   MediaStream? _localStream;
//   final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
//   bool _inCalling = false;
//   DesktopCapturerSource? selectedSource;
//   String uuid = getUuid().v4();

//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }

//   Future<void> _init() async {
//     await _localRenderer.initialize();
//     await _initializeJanus();
//   }

//   Future<void> _initializeJanus() async {
//     websocketTransport = WebSocketJanusTransport(url: widget.serverUrl);
//     client = JanusClient(transport: websocketTransport!);
//     session = await client?.createSession();
//   }

//   void _handleJanusEvents() {
//     videoRoomPlugin?.typedMessages?.listen((event) async {
//       final data = event.event.plugindata?.data;
//       if (data is VideoRoomJoinedEvent) {
//         final sdp = await videoRoomPlugin?.createOffer(
//             audioRecv: false, videoRecv: false);
//         if (sdp != null) {
//           await videoRoomPlugin?.configure(bitrate: 3000000, sessionDescription: sdp);
//         }
//       }
//       if (event.jsep != null) {
//         await videoRoomPlugin?.handleRemoteJsep(event.jsep!);
//       }
//     });
//   }

//   Future<void> shareScreenAndSendToJanus(BuildContext context) async {
//     if (session == null) return;
//     videoRoomPlugin = await session?.attach<JanusVideoRoomPlugin>();
//     _handleJanusEvents();

//     DesktopCapturerSource? source;
//     if (WebRTC.platformIsDesktop) {
//       source = await showDialog<DesktopCapturerSource>(
//         context: context,
//         builder: (context) => ScreenSelectDialog(),
//       );
//     }

//     await _startForegroundAndCallKeep();

//     await _shareScreen(source);
//   }

//   Future<void> _startForegroundAndCallKeep() async {
// if (WebRTC.platformIsAndroid) {
//   // Initialize the foreground task for Android
//    FlutterForegroundTask.init(
//     androidNotificationOptions: AndroidNotificationOptions(
//       channelId: 'screenshare_channel',
//       channelName: 'Screen Share',
//       channelDescription: 'Screen sharing is running',
//       channelImportance: NotificationChannelImportance.HIGH,
//     ),
//     iosNotificationOptions: const IOSNotificationOptions(showNotification: true),
//     foregroundTaskOptions: ForegroundTaskOptions(
//       eventAction: ForegroundTaskEventAction.nothing(),
//       autoRunOnBoot: true,
//       allowWakeLock: true,
//       allowWifiLock: true,
//     ),
//   );
// }
//   }

//   Future<void> _shareScreen(DesktopCapturerSource? source) async {
//     selectedSource = source;
//     try {
//       final constraints = <String, dynamic>{
//         'video': true,
//         'audio': true,
//       };
//       if (WebRTC.platformIsIOS) constraints['video'] = {'deviceId': 'broadcast'};
//       if (WebRTC.platformIsDesktop && source != null) {
//         constraints['video'] = {'deviceId': source.id};
//       }

//       _localStream = await videoRoomPlugin?.initializeMediaDevices(
//         mediaConstraints: constraints,
//         useDisplayMediaDevices: true,
//       );

//       _localStream?.getVideoTracks()[0].onEnded = () {
//         print("Screen sharing stopped.");
//         _hangUp();
//       };

//       _localRenderer.srcObject = _localStream;

//       setState(() => _inCalling = true);

//       await videoRoomPlugin?.joinPublisher(widget.roomId, displayName: widget.username);
//     } catch (e) {
//       print("Error sharing screen: $e");
//     }
//   }

//   Future<void> _hangUp() async {
//     try {
//       _localStream?.getTracks().forEach((track) => track.stop());
//       await _localStream?.dispose();
//       _localRenderer.srcObject = null;
//       _localStream = null;

//       await videoRoomPlugin?.hangup();

//       setState(() => _inCalling = false);
//     } catch (e) {
//       print("Error stopping call: $e");
//     }
//   }

//   @override
//   void dispose() {
//     _hangUp();
//     _localRenderer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!widget.isPublisher) return Container();

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         SizedBox(height: 200, width: 200, child: RTCVideoView(_localRenderer)),
//         IconButton(
//           onPressed: () async {
//             if (_inCalling) {
//               await _hangUp();
//             } else {
//               await shareScreenAndSendToJanus(context);
//             }
//           },
//           icon: Icon(Icons.screen_share),
//         ),
//       ],
//     );
//   }
// }

