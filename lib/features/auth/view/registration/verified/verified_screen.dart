import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class EmailMobileVerifiedScreen extends StatelessWidget {
  const EmailMobileVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiAuthUIBody(
        context: context,
        crossAxisAlignment:
        CrossAxisAlignment.center,
        mainAxisAlignment:
        MainAxisAlignment.center,
        widgetLists: [
          const Expanded(flex: 2, child: Text(''),),
          WidgetUtils.text(
              textAlign: TextAlign.center,
              title: 'Email & Mobile verified \nSuccessfully',
              textStyle: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(color: RmiColors.blackColor)),
          WidgetUtils.verticalSpacing(20),
          SvgPicture.asset(SvgImagePath.circularCheck,color: RmiColors.greenColor,),
          WidgetUtils.verticalSpacing(20),
          WidgetUtils.text(
              textAlign: TextAlign.center,
              title: 'Complete your profile to onboard Successfully',
              textStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium?.copyWith(color: RmiColors.blackColor)),
          const Expanded(flex: 5, child: Text(''),),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: WidgetUtils.gradientAppButton(
                enabled: true,
                onPressed: () async {
                  Get.offAllNamed(RouteName.addProfileScreen);
                },
                width: Dimensions.screenWidth(context),
                buttonLabel: Labels.continueLbl,
                isLoading: false,
                context: context),
          ),
        ]);
  }
}
