import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/routing/route_config.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';

import 'config/config.dart';
import 'features/push_notifications/viewmodel/push_notifications_viewmodel.dart';
import 'theme/app_theme.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final PushNotificationController controller = Get.put(PushNotificationController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Reach My India',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.basic,
      getPages: AppRoutes.appRoutes(),
      ///COMMENTED go_router for now
      /*      routeInformationParser: AppRoutes().router.routeInformationParser,
      routerDelegate: AppRoutes().router.routerDelegate,
      routeInformationProvider: AppRoutes().router.routeInformationProvider,*/
    );
  }
}
