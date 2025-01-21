import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import 'package:internet_apps/core/domain/network/services/api_service.dart';
import 'package:internet_apps/core/locator/locator.dart';
import '../../data/data_sources/local.dart';
import '../../utils/toast_helper.dart';


class NotificationService {

  static NotificationService instance= NotificationService();

  static NotificationService getInstance(){
    return instance;
  }

  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static void initNotification()async{
    getToken();
    requestNotificationPermission();
  }


  static Future<void> getToken() async {
    String? token = await messaging.getToken().then((token) {
      if(HiveService.authBox!.get('token')!=null) {
        getIt<ApiServices>().post(ApiConfig.setFcm, body: {"fcm": token});
      }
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

   void setupFirebaseMessagingListeners() {
    try {
      FirebaseMessaging.onMessage.listen((RemoteMessage message) { //forground
        print('Message received: ${message.notification?.title}');
        ToastHelper.notificationToast(
            title: message.notification!.title!,
            body: message.notification!.body!);
      });
      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
    }
    catch(error){
      print(error);
    }
  }

   Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    print('Handling a background message: ${message.notification?.title}');
    ToastHelper.notificationToast(
        title: message.notification!.title!,
        body: message.notification!.body!);
  }

  Future<void> _firebaseMessagingForeGroundHandler(RemoteMessage message) async {
    print('Handling a foreground message: ${message.notification?.title}');
    ToastHelper.notificationToast(
        title: message.notification!.title!,
        body: message.notification!.body!);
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



