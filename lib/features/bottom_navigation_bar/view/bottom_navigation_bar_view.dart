import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/auth_mobile/viewmodel/mobile_auth_viewmodel.dart';
import 'package:reachmyindia_repo/features/bottom_navigation_bar/viewmodel/bottom_navigation_bar_controller.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/view/dde_pending_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/instructions/views/instructions_view.dart';
import 'package:reachmyindia_repo/features/drawer/view/drawer_view.dart';
import 'package:reachmyindia_repo/features/help_us_to_improve/view/help_us_to_improve_view.dart';
import 'package:reachmyindia_repo/features/transaction_history/view/transaction_history_view.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class RMIBottomNavigationBarView extends StatelessWidget {
  RMIBottomNavigationBarView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final BottomNavigationBarController bottomNavigationBarController =
      Get.put(BottomNavigationBarController());

  List<Widget> widgetLists = [
    InstructionScreen(),
    DashboardView(),
    TransactionsHistoryListView()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => WidgetUtils.rmiScaffold(
        key: _scaffoldKey,
        showBottomNavigationBar: true,
        drawer: DrawerView(),
        bgColor: RmiColors.backgroundWhite,
        body: widgetLists[bottomNavigationBarController.currentIndex.value],
        bottomNavigationBar: WidgetUtils.customBottomNavigationBar(
          elevation: 0,
          context: context,
          labels: StaticData.bottomBarLabels,
          svgAssets: StaticData.bottomBarSvgAssets,
          activeSvgAssets: StaticData.bottomBarActiveSvgAssets,
          height: 70,
          currentIndex: bottomNavigationBarController.currentIndex.value,
          onTap: (index) => bottomNavigationBarController.changeTabIndex(index),
          selectedItemColor: RmiColors.selectedItemColor,
          unselectedItemColor: RmiColors.unSelectedItemColor,
          backgroundColor: RmiColors.whiteColor,
          tilePadding: 8,
          tileBgColor: RmiColors.lightBgThemeColor,
          unselectedTextColor: RmiColors.fontDarkGrey,
          iconSize: 18.0,
        ),
      ),
    );
  }
}
