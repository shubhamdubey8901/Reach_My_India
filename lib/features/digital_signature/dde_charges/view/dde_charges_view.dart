import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/ddeESign/viewmodel/dde_signing_view_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_charges/viewmodel/dde_charges_controller.dart';
import 'package:reachmyindia_repo/features/payment/payment_methods/view/payment_methods_helper_view.dart';
import 'package:reachmyindia_repo/features/payment/payment_methods/viewmodel/payment_methods_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DDEChargesView extends StatelessWidget {
  DDEChargesView({super.key});

  final DDEPaymentDetailsPageController ddePaymentDetailsPageController =
      Get.put(DDEPaymentDetailsPageController());

  DDESignViewModel ddeSignViewModel = Get.put(DDESignViewModel());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => WidgetUtils.restrictOnWillPop(context),
      child: WidgetUtils.rmiScaffold(
        bgColor: RmiColors.lightBgThemeColor,
        appbar: AppBar(
          toolbarHeight: Dimensions.screenHeight(context) / 12,
          backgroundColor: RmiColors.transparent,
          title: WidgetUtils.text(
              title: "Digital Agreement Signing\nFee Details",
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: RmiColors.fontDarkGrey,
                  fontSize: 18)),
          leading: IconButton(
            onPressed: () {
              if (ddeSignViewModel.isSubmittingDDESignDoc.value ||
                  ddeSignViewModel.isUpdatingPaymentResponse.value) {
              } else {
                Get.back();
              }
            },
            icon: WidgetUtils.svgAssetImage(
                imagePath: SvgImagePath.backIcon, height: 18, width: 20),
            iconSize: 15,
          ),
          /*actions: [
            IconButton(
                icon: SvgPicture.asset(SvgImagePath.notificationIcon),
                onPressed: () {}),
            IconButton(
                icon: SvgPicture.asset(SvgImagePath.hamBurgerIcon),
                onPressed: () {}),
          ],*/
        ),
        body: Obx(() {
          if (ddePaymentDetailsPageController
              .isFetchingDDESignAmountDetails.value) {
            return WidgetUtils.showLoadingIndicator();
          } else {
            return WidgetUtils.rmiColumn(
              children: [
                WidgetUtils.rmiContainer(
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(15),
                  child: WidgetUtils.rmiColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WidgetUtils.text(
                          title: "Fee Details",
                          textStyle: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: RmiColors.fontDarkGrey,
                                  fontSize: 14)),
                      WidgetUtils.verticalSpacer(8),
                      ...ddePaymentDetailsPageController.feeDetails.entries.map(
                        (entry) => entry.value == 0.00
                            ? const SizedBox.shrink()
                            : Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4.0),
                                child: WidgetUtils.rmiRow(
                                  mainAxisAlignMent:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    WidgetUtils.text(
                                        title: entry.key,
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: RmiColors.blackTextColor,
                                                fontSize: 14)),
                                    WidgetUtils.text(
                                        title: StringHelper.formatToTwoDecimals(
                                            value: entry.value),
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: RmiColors.blackTextColor,
                                                fontSize: 14)),
                                  ],
                                ),
                              ),
                      ),
                      WidgetUtils.verticalSpacer(15),
                      WidgetUtils.horizontalDivider(
                          dividerColor: RmiColors.dividerColor),
                      WidgetUtils.verticalSpacer(10),
                      WidgetUtils.rmiRow(
                        mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                        children: [
                          WidgetUtils.text(
                              title: Labels.totalAmount,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: RmiColors.blackTextColor,
                                      fontSize: 14)),
                          WidgetUtils.text(
                              title: StringHelper.formatToTwoDecimals(
                                      value: ddePaymentDetailsPageController
                                          .totalAmount.value)
                                  .toString(),
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: RmiColors.blackTextColor,
                                      fontSize: 14)),
                        ],
                      ),
                      WidgetUtils.verticalSpacer(15),

                      ///Terms and condition checkbox
                      WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.rmiCheckBox(
                                activeColor: RmiColors.primaryColor,
                                checkBoxValue: ddePaymentDetailsPageController
                                    .isTncAccepted.value,
                                onChanged: (value) {
                                  if (!ddeSignViewModel
                                      .isUpdatingPaymentResponse.value) {
                                    ddePaymentDetailsPageController
                                        .toggleCheckbox(context);
                                  } else {}
                                }),
                            Expanded(
                              child: WidgetUtils.text(
                                  title: Labels.clickHereToReadTnC,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: RmiColors.primaryColor,
                                          fontSize: 14)),
                            )
                          ]),

                      /*WidgetUtils.rmiRow(
                            mainAxisAlignMent: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                WidgetUtils.rmiCheckBox(
                                    activeColor: RmiColors.primaryColor,
                                    checkBoxValue: ddePaymentDetailsPageController
                                        .isTncAccepted.value,
                                    onChanged: (value) =>
                                        ddePaymentDetailsPageController
                                            .toggleCheckbox(context)),
                                Expanded(
                                  child: WidgetUtils.text(
                                      title: Labels.clickHereToReadTnC,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: RmiColors.primaryColor,
                                              fontSize: 14)),
                                )
                              ]),*/
                      WidgetUtils.verticalSpacer(10),
                      WidgetUtils.gradientAppButton(
                          width: Dimensions.screenWidth(context),
                          height: 50,
                          onPressed: () async {
                            await ddePaymentDetailsPageController
                                .handlePayment();
                          },
                          isLoading: ddeSignViewModel
                                  .isSubmittingDDESignDoc.value ||
                              ddeSignViewModel.isUpdatingPaymentResponse.value,
                          enabled: double.parse(ddePaymentDetailsPageController
                                      .totalAmount.value
                                      .toString())
                                  .isGreaterThan(0.0) &&
                              ddePaymentDetailsPageController
                                  .isTncAccepted.value,
                          context: context,
                          buttonLabel: 'Continue to Pay',
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      WidgetUtils.verticalSpacer(20),
                      WidgetUtils.text(
                          title:
                              'Note : Cancellation of Digital Estamp application is not possible.',
                          textStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: RmiColors.primaryColor,
                                  fontSize: 13)),
                    ],
                  ),
                ),
                const Spacer(),
                Visibility(
                  visible: ddeSignViewModel.isUpdatingPaymentResponse.value,
                  child: WidgetUtils.rmiContainer(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    child: WidgetUtils.text(
                      title:
                          'Do not press back or exit. Your digital agreement is being processed and will be completed shortly.\nPlease wait.',
                      textStyle: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                              color: RmiColors.darkGreyColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                WidgetUtils.verticalSpacing(40),
                WidgetUtils.rmiCMSLogoWithText(context: context),
                WidgetUtils.verticalSpacing(10),
              ],
            );
          }
        }),
      ),
    );
  }
}
