import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/app_info/viewmodel/app_info_viewmodel.dart';
import 'package:reachmyindia_repo/features/splash/viewmodel/splash_viewmodel.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController());
  final AppInfoViewModel appInfoViewModel = Get.put(AppInfoViewModel());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: RmiColors.whiteColor,
      height: Dimensions.screenHeight(context),
      width: Dimensions.screenWidth(context),
      child: WidgetUtils.rmiColumn(
        mainAxisAlignMent: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          WidgetUtils.assetImage(
            imagePath: PngImagePath.logo,
            height: 100,
            width: 200,
          ),
          const Spacer(),
          /*Obx(() => Text(
                "V ${appInfoViewModel.appVersion.value} "
            ///        "(${appInfoViewModel.buildNumber.value})"
            ,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.blueGrey,
                    fontSize: 12,
                    fontWeight: FontWeight.w500),
              )),*/
          WidgetUtils.rmiCMSLogoWithText(context: context),
          WidgetUtils.verticalSpacing(30),
        ],
      ),
    );
  }
}
