import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/splash/view/splash_screen.dart';
import 'package:reachmyindia_repo/features/splash/viewmodel/splash_viewmodel.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';

void main() {
  testWidgets('SplashScreen renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(
      GetMaterialApp(
        home: SplashScreen(),
      ),
    );

    // Verify the background color
    final container = tester.widget<Container>(find.byType(Container).first);
    expect(container.color, equals(RmiColors.bgGreyColor));

    // Verify logo is displayed
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('Controller initialized and timer starts', (WidgetTester tester) async {
    final controller = SplashController();
    Get.put(controller);

    await tester.pumpWidget(
      GetMaterialApp(
        home: SplashScreen(),
      ),
    );

    // Verify controller is initialized
    expect(Get.find<SplashController>(), equals(controller));

    // Verify timer will trigger after 3 seconds
    expect(controller.isUserOnBoarded.value, false);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(controller.isUserOnBoarded.value, isNot(equals(false)));
  });
}