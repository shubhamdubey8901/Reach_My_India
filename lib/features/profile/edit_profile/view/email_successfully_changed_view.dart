import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class EmailSuccessfullyChangedView extends StatelessWidget {
  EmailSuccessfullyChangedView({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
        body: Padding(
      padding: const EdgeInsets.all(24.0),
      child: WidgetUtils.rmiColumn(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignMent: MainAxisAlignment.center,
          children: [
            const Spacer(),
            WidgetUtils.text(
                title: Labels.emailSuccessfullyChange,
                textStyle: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700, fontSize: 24),textAlign: TextAlign.center),
            WidgetUtils.verticalSpacer(10),
            SvgPicture.asset(SvgImagePath.successBlueIcon),
            const Spacer(),
            WidgetUtils.gradientAppButton(
                width: Dimensions.width(context, 1),
                onPressed: () {
                  Get.back();
                },
                buttonLabel: Labels.continueButton,
                enabled: true,buttonColor: RmiColors.labelIsNewColor,
                isLoading: false,
                context: context)
          ]),
    ));
  }
}
