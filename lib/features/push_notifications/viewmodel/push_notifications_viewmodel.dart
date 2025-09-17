import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';

class PushNotificationController extends GetxController {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  RxString fcmToken = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initFCM();
  }

  void _initFCM() async {
    await _messaging.requestPermission();
    fcmToken.value = await _messaging.getToken() ?? '';

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (kDebugMode) {
        print("Foreground message: ${message.notification?.title}");
      }
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        showStyledNotification(
          hashCode: notification.hashCode,
          title: notification.title ?? '',
          body: notification.body ?? '',
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      print("Notification clicked: ${message.notification?.title}");
      if (notification != null && android != null) {
        showStyledNotification(
          hashCode: notification.hashCode,
          title: notification.title ?? '',
          body: notification.body ?? '',
        );
      }
    });
  }

  Future<void> showStyledNotification(
      {required int hashCode,
      required String title,
      required String body}) async {
    final androidDetails = AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      channelDescription: 'Staging - notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      vibrationPattern: Int64List.fromList([0, 500, 100, 500]),
      icon: 'rmi_icon',
      largeIcon: const DrawableResourceAndroidBitmap('rmi_icon'),
      color: RmiColors.primaryColor,
      colorized: true,
      styleInformation: BigTextStyleInformation(
        title,
        contentTitle: body,
        htmlFormatContent: true,
        htmlFormatContentTitle: true,
        // summaryText: 'Use Code: RENTNEW',
      ),
      ticker: 'RMI Notification',
      visibility: NotificationVisibility.public,
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      hashCode,
      title,
      body,
      notificationDetails,
      payload: PathName.rmiBottomNavigationBar,
    );
  }
}
