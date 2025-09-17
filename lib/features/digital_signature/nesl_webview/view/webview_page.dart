import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/nesl_webview/viewmodel/nesl_viewmodel.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NeslWebViewPage extends StatelessWidget {
  NeslWebViewPage({super.key});

  final NeslViewModel neslViewModel = Get.put(NeslViewModel());

  @override
  Widget build(BuildContext context) {
    return Obx(() => WidgetUtils.rmiScaffold(
      /*appbar: WidgetUtils.rmiAppbar(
          titleWidget: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              WidgetUtils.text(
                  title: 'ReachMyIndia',
                  textStyle: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: RmiColors.whiteColor)),
              InkWell(
                  onTap: (){
                    Get.offAllNamed(RouteName.rmiBottomNavigationBar);
                  },
                  child: const Icon(Icons.home,color: RmiColors.whiteColor,))
            ],
          )),*/
      bgColor: RmiColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: WebViewWidget(
                  controller: neslViewModel.webViewController.value),
            ),
            WidgetUtils.verticalSpacing(15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: WidgetUtils.gradientAppButton(
                width: Dimensions.screenWidth(context),
                  onPressed: () {
                    Get.offAllNamed(RouteName.ddePendingListView);
                  },
                  buttonLabel: 'Back',
                  enabled: true,
                  isLoading: false,
                  context: context),
            ),
            WidgetUtils.verticalSpacing(15),
          ],
        ),
      ),
    ));
  }
}
