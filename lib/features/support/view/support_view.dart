import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiAuthScaffold(
        title: '',
        padding: const EdgeInsets.all(20),
        context: context,
        boxDecoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(20), topLeft: Radius.circular(20))),
        child: WidgetUtils.rmiRow(children: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: SvgPicture.asset(
              SvgImagePath.backIcon,
              height: 20,
              color: RmiColors.whiteColor,
              width: 20,
            ),
          ),
          WidgetUtils.horizontalSpacing(10),
          WidgetUtils.text(
              title: Labels.support,
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.whiteColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 18))
        ]),
        widgetLists: [
          WidgetUtils.verticalSpacing(5),
          Align(
              alignment: Alignment.center,
              child: SvgPicture.asset(SvgImagePath.supportIcon)),
          WidgetUtils.verticalSpacing(10),
          Align(
            alignment: Alignment.center,
            child: WidgetUtils.text(
                title: Labels.youCanReachOutToRMI,
                textStyle: RmiTextStyles.semiBoldTextStyle(context)),
          ),
          WidgetUtils.verticalSpacing(15),
          WidgetUtils.rmiRow(children: [
            SvgPicture.asset(SvgImagePath.messageIcon),
            WidgetUtils.horizontalSpacing(8),
            WidgetUtils.text(
                title: Labels.email,
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: RmiColors.fontDarkGrey,
                    fontWeight: FontWeight.w400,
                    fontSize: 12))
          ]),
          WidgetUtils.verticalSpacing(5),
          WidgetUtils.text(
              title: Labels.rmiEmail,
              textStyle: RmiTextStyles.semiBoldTextStyle(context)),
          WidgetUtils.verticalSpacing(
              Dimensions.screenHeight(context) < 600 ? 10 : 15),
          WidgetUtils.horizontalDivider(),
          WidgetUtils.verticalSpacing(
              Dimensions.screenHeight(context) < 600 ? 10 : 15),
          WidgetUtils.rmiRow(children: [
            SvgPicture.asset(SvgImagePath.phoneIcon),
            WidgetUtils.horizontalSpacing(8),
            WidgetUtils.text(
                title: Labels.phone,
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: RmiColors.fontDarkGrey,
                    fontWeight: FontWeight.w400,
                    fontSize: 12))
          ]),
          WidgetUtils.verticalSpacing(5),
          WidgetUtils.text(
              title: Labels.rmiContactNumber,
              textStyle: RmiTextStyles.semiBoldTextStyle(context)),
          WidgetUtils.verticalSpacing(15),
          Expanded(
            child: WidgetUtils.rmiContainer(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: RmiColors.lightBgThemeColor,
                    borderRadius: BorderRadius.circular(16)),
                child: WidgetUtils.rmiColumn(children: [
                  WidgetUtils.rmiRow(children: [
                    SvgPicture.asset(SvgImagePath.addressIcon),
                    WidgetUtils.horizontalSpacing(8),
                    WidgetUtils.text(
                        title: Labels.address,
                        textStyle: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                color: RmiColors.fontDarkGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: Dimensions.screenHeight(context) < 600
                                    ? 10
                                    : 12))
                  ]),
                  WidgetUtils.verticalSpacing(
                      Dimensions.screenHeight(context) < 600 ? 5 : 10),
                  WidgetUtils.text(
                      title: Labels.rmiMumbaiAddress,
                      textStyle: RmiTextStyles.semiBoldTextStyle(context)),
                  WidgetUtils.verticalSpacing(10),
                  WidgetUtils.text(
                      title: Labels.rmiBangaloreAddress,
                      textStyle: RmiTextStyles.semiBoldTextStyle(context)),
                ])),
          ),
          const Spacer(),
          WidgetUtils.rmiCMSLogoWithText(context: context),
        ]);
  }
}
