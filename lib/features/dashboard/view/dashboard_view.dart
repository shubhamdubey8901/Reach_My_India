import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_helper.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/features/drawer/view/drawer_view.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final DashboardController dashboardController =
      Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => WillPopScope(
          onWillPop: () => WidgetUtils.onWillPopCloseApp(context),
          child: SafeArea(
            child: WidgetUtils.rmiScaffold(
              key: _scaffoldKey,
              showBottomNavigationBar: true,
              drawer: DrawerView(),
              appbar: WidgetUtils.rmiPreferredSizeWidget(
                widthManage: 100,
                context: context,
                onPressedMenu: () {
                  _scaffoldKey.currentState!.openEndDrawer();
                },
                centerTitle: false,
                elevation: 0,
                title: 'Welcome ${dashboardController.userName.value}',
                height: 70,
              ),
              bgColor: RmiColors.lightBgThemeColor,
              body: WidgetUtils.dashboardBodyUI(
                padding: const EdgeInsets.all(15),
                context: context,
                widgetLists: [
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(RouteName.documentDetails);
                    },
                    child: buildHeaderBanner(context)
                  ),
                  WidgetUtils.verticalSpacer(15),
                  dashboardController.allTransactions.value.isNotEmpty
                      ? Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(PathName.ddePendingListView);
                              },
                              child: WidgetUtils.rmiContainer(
                                color: RmiColors.backgroundYellow,
                                alignment: Alignment.topLeft,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    WidgetUtils.text(
                                        title:
                                            'You have pending Digital Agreement Signing',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                                color: RmiColors.fontDarkGrey,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13)),
                                    WidgetUtils.verticalSpacer(5),
                                    WidgetUtils.text(
                                        title: 'Continue now >',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                                color: RmiColors.blueTextColor,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13)),
                                  ],
                                ),
                              ),
                            ),
                            WidgetUtils.verticalSpacer(15),
                          ],
                        )
                      : const SizedBox.shrink(),
                  buildServiceTilesSection(context),
                  WidgetUtils.verticalSpacer(20),
                  WidgetUtils.text(
                      title: 'See What’s Coming',
                      textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: RmiColors.fontDarkGrey,
                          fontWeight: FontWeight.w700,
                          fontSize: 13)),
                  buildComingSoonCard(context),
                  buildSupportUI(context),

                  // SizedBox(child: buildNotification(context)),
                  // buildHelpSection(context),

                  // WidgetUtils.verticalSpacer(10),
                  // buildInviteFriendsBanner(context),
                  WidgetUtils.verticalSpacer(10),
                  WidgetUtils.rmiCMSLogoWithText(context: context)
                  // buildHelpSection(context),
                ],
              ),
            ),
          ),
        ));
  }
}
