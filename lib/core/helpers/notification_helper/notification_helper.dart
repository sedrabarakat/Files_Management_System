import 'package:firebase_messaging/firebase_messaging.dart';

import '../../data/data_sources/local.dart';


class NotificationService {

  static NotificationService instance= NotificationService();

  static NotificationService getInstance(){
    return instance;
  }

  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static void initNotification()async{
    getToken();
    requestNotificationPermission();
    setupFirebaseMessagingListeners();
  }


  static Future<void> getToken() async {
    String? token = await messaging.getToken().then((token) {
      HiveService.authBox!.put('FcmToken', token);
      print('FCM Token: $token');
    }).catchError((error) {
      print('Error obtaining token: $error');
    });
  }


  static void requestNotificationPermission() async {
    NotificationSettings settings =
    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  static void setupFirebaseMessagingListeners() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message received: ${message.notification?.title}');
      // Handle foreground notification
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    print('Handling a background message: ${message.notification?.title}');
  }


}
/*

 void _showFlutterNotification(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
   // FlutterToast.successToast(notification?.body);
    // Feel free to add UI according to your preference, I am just using a custom Toast.
  }

class NotificationHelper{

  static Future<void> getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");
  }

  static void requestNotificationPermission() async {
    NotificationSettings settings =
    await FirebaseMessaging.instance.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  static void setupFirebaseMessagingListeners() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message received: ${message.notification?.title}');
    });

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }
  static Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    print('Handling a background message: ${message.notification?.title}');
  }
}
*/



