import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class PushNotifications extends StatefulWidget {
  const PushNotifications({super.key});

  @override
  State<PushNotifications> createState() => _PushNotificationsState();
}

class _PushNotificationsState extends State<PushNotifications> {
  String? deviceToken = "";

  @override
  void initState() {
    super.initState();
    requestNotificationPermission();
    getToken();
    handleForegroundMessages();
    handleTerminatedStateMessage();
  }

  /// Request Notification Permission (Android 13+ required)
  Future<void> requestNotificationPermission() async {
    NotificationSettings settings =
        await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print("User Permission Status: ${settings.authorizationStatus}");
  }

  /// Get FCM Device Token
  void getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    setState(() {
      deviceToken = token;
    });
    print("Device Token: $deviceToken");
  }

  /// Handle Notifications when app is in foreground
  void handleForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground message received");

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(message.notification?.title ?? "No Title"),
          content: Text(message.notification?.body ?? "No Body"),
        ),
      );
    });
  }

  /// Handle Notification click when app is TERMINATED and opened
  void handleTerminatedStateMessage() async {
    RemoteMessage? message =
        await FirebaseMessaging.instance.getInitialMessage();

    if (message != null) {
      print("App opened from TERMINATED state");
      print("Title: ${message.notification?.title}");
      print("Body: ${message.notification?.body}");

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("App opened from background"),
          content: Text(
            "${message.notification?.title ?? ''}\n${message.notification?.body ?? ''}",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Push Notifications"),
      ),
      body: Center(
        child: Text(
          "Device Token:\n${deviceToken ?? 'No Token Available'}",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}






























// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';

// class PushNotifications extends StatefulWidget {
//   const PushNotifications({super.key});

//   @override
//   State<PushNotifications> createState() => _PushNotificationsState();
// }

// class _PushNotificationsState extends State<PushNotifications> {
//   String? deviceToken="";

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getToken();
//     forGroundMessaging();
//     checkTerminalState();
//   }
//   void getToken() async{
//     String? token = await FirebaseMessaging.instance.getToken();
//     setState(() {
//       deviceToken=token;
//     });
//     print("Device token : $deviceToken");

//   }

//   void forGroundMessaging(){
//     FirebaseMessaging.onMessage.listen((RemoteMessage message){
//       showDialog(context: context, 
//       builder: (_) => AlertDialog(
//         title: Text("${message.notification?.title}"),
//         content: Text("${message.notification?.body}"),
//       ));
//     });
//   }

//   void checkTerminalState() async{
//     RemoteMessage? message = await FirebaseMessaging.instance.getInitialMessage();

//     if(message != null){
//       showDialog(context: context, builder: (_)=> AlertDialog(
//         title: Text("App opened from terminated"),
//         content: Text(
//           "${message.notification?.title} \n ${message.notification?.body}",
//         ),
//       ));
//       print("Terminated message clicked");
//       print("Title : ${message.notification?.title}");
//       print("body : ${message.notification?.body}");

//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Push notification screen"),
//       ),
//       body: Center(
//         child: Text("Device token : ${deviceToken?? "No token Available"}"),
//       ),
      
//     );
//   }
// }









// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';

// class PushNotifications extends StatefulWidget {
//   const PushNotifications({super.key});

//   @override
//   State<PushNotifications> createState() => _PushNotificationsState();
// }

// class _PushNotificationsState extends State<PushNotifications> {
//   String? deviceToken="";

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getToken();
//     forGroundMessaging();
//     checkTerminalState();
//   }
//   void getToken() async{
//     String? token = await FirebaseMessaging.instance.getToken();
//     setState(() {
//       deviceToken=token;
//     });
//     print("Device token : $deviceToken");

//   }

//   void forGroundMessaging(){
//     FirebaseMessaging.onMessage.listen((RemoteMessage message){
//       showDialog(context: context, 
//       builder: (_) => AlertDialog(
//         title: Text("${message.notification?.title}"),
//         content: Text("${message.notification?.body}"),
//       ));
//     });
//   }

//   void checkTerminalState() async{
//     RemoteMessage? message = await FirebaseMessaging.instance.getInitialMessage();

//     if(message != null){
//       showDialog(context: context, builder: (_)=> AlertDialog(
//         title: Text("App opened from terminated"),
//         content: Text(
//           "${message.notification?.title} \n ${message.notification?.body}",
//         ),
//       ));
//       print("Terminated message clicked");
//       print("Title : ${message.notification?.title}");
//       print("body : ${message.notification?.body}");

//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Push notification screen"),
//       ),
//       body: Center(
//         child: Text("Device token : ${deviceToken?? "No token Available"}"),
//       ),
      
//     );
//   }a
// }