import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/deep_linking/viewmodel/deeplink_controller.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';

import '../main.dart';

class Config {

  initialize() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    SystemChrome.setSystemUIOverlayStyle( SystemUiOverlayStyle(
        statusBarColor: RmiColors.lightBgThemeColor,
        systemNavigationBarColor: RmiColors.lightBgThemeColor,
        statusBarIconBrightness: Brightness.dark
    ));
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    await initializeNotifications();
    DeeplinkController deeplinkController = Get.put(DeeplinkController());
    deeplinkController.onInit();
  }

  initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        if (response.payload != null) {
          await openFile(response.payload);
        }
      },
    );
  }

  Future<void> openFile(String? filePath) async {
    if (filePath != null) {
      await OpenFile.open(filePath);
    }
  }
}
