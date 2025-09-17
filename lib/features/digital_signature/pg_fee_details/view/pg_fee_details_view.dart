import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/ddeESign/viewmodel/dde_signing_view_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_charges/viewmodel/dde_charges_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/pg_fee_details/viewmodel/pg_fee_details_viewmodel.dart';
import 'package:reachmyindia_repo/features/payment/payment_methods/view/payment_methods_helper_view.dart';
import 'package:reachmyindia_repo/features/payment/payment_methods/viewmodel/payment_methods_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:shimmer/shimmer.dart';

class PaymentGatewayChargesView extends StatelessWidget {
  PaymentGatewayChargesView({super.key});

  final PaymentGatewayChargesViewModel paymentGatewayChargesViewModel =
      Get.put(PaymentGatewayChargesViewModel());

  final PaymentController paymentController = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => WidgetUtils.restrictOnWillPop(context),
      child: WidgetUtils.rmiScaffold(
        bgColor: RmiColors.lightBgThemeColor,
        appbar: AppBar(
          automaticallyImplyLeading: false,
          toolbarHeight: Dimensions.screenHeight(context) / 12,
          backgroundColor: RmiColors.transparent,
          title: WidgetUtils.text(
              title: "Digital Agreement Signing\nPayment Details",
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: RmiColors.fontDarkGrey,
                  fontSize: 18)),
          /*leading: IconButton(
            onPressed: () {
              if (paymentGatewayChargesViewModel
                      .isFetchingPaymentGatewayCharges.value
                  // || ddeSignViewModel.isUpdatingPaymentResponse.value
                  ) {
              } else {
                Get.back();
              }
            },
            icon: WidgetUtils.svgAssetImage(
                imagePath: SvgImagePath.backIcon, height: 18, width: 20),
            iconSize: 15,
          ),*/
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
          if (paymentController.isFetchingAvailablePayModes.value) {
            return WidgetUtils.showLoadingIndicator();
          } else {
            return SingleChildScrollView(
              child: WidgetUtils.rmiColumn(
                children: [
                  WidgetUtils.verticalSpacer(10),
                  ///Do not press back or exit.
                  Visibility(
                    visible: paymentGatewayChargesViewModel
                        .isUpdatingPaymentResponse.value,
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
                  WidgetUtils.rmiContainer(
                    margin: const EdgeInsets.all(15),
                    padding: const EdgeInsets.all(15),
                    child: WidgetUtils.rmiColumn(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WidgetUtils.text(
                            title: "Application Number",
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: RmiColors.fontDarkGrey,
                                    fontSize: 14)),
                        WidgetUtils.verticalSpacer(5),
                        WidgetUtils.text(
                            title: paymentGatewayChargesViewModel
                                .applicationNumber.value,
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: RmiColors.fontDarkGrey,
                                    fontSize: 14)),
                        WidgetUtils.verticalSpacer(5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            WidgetUtils.text(
                                title: "Name : ",
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: RmiColors.fontDarkGrey,
                                        fontSize: 14)),
                            WidgetUtils.horizontalSpacing(3),
                            Expanded(
                              child: WidgetUtils.text(
                                  title: paymentGatewayChargesViewModel
                                      .username.value,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: RmiColors.fontDarkGrey,
                                          fontSize: 14)),
                            ),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(5),
                        Row(
                          children: [
                            WidgetUtils.text(
                                title: "Mobile : ",
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: RmiColors.fontDarkGrey,
                                        fontSize: 14)),
                            WidgetUtils.horizontalSpacing(3),
                            WidgetUtils.text(
                                title: paymentGatewayChargesViewModel
                                    .userMobileNo.value,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: RmiColors.fontDarkGrey,
                                        fontSize: 14)),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.horizontalDivider(
                            dividerColor: RmiColors.greyColor),
                        WidgetUtils.verticalSpacer(10),

                        ///Payment methods
                        //                visible: !(paymentGatewayChargesViewModel
                        //                                   .isPaymentLoading.value ||
                        //                               paymentGatewayChargesViewModel
                        //                                   .isUpdatingPaymentResponse.value),
                        paymentController
                                .isFetchingAvailablePayModes.value
                            ? WidgetUtils.showLoadingIndicator()
                            : WidgetUtils.rmiColumn(children: [
                                WidgetUtils.text(
                                    title: Labels.selectPaymentMethod,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                            color: RmiColors.fontDarkGrey,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15)),
                                WidgetUtils.verticalSpacer(10),
                                ...List.generate(
                                    paymentController.availablePaymentMethods
                                        .length, (index) {
                                  final method = paymentController
                                      .availablePaymentMethods[index];
                                  return Obx(() => PaymentMethodTile(
                                        title: method.SubPaymodeDesc,
                                        iconPath: method.SubPaymodeDesc ==
                                                'Credit Card'
                                            ? SvgImagePath.creditCard
                                            : method.SubPaymodeDesc ==
                                                    "Debit Card"
                                                ? SvgImagePath.creditCard
                                                : method.SubPaymodeDesc ==
                                                        'Internet Banking'
                                                    ? SvgImagePath.netBanking
                                                    : method.SubPaymodeDesc ==
                                                            'UPI'
                                                        ? SvgImagePath.upi
                                                        : SvgImagePath
                                                            .viewIcon,
                                        selected: paymentController
                                                .selectedPaymode
                                                .value
                                                ?.SubPaymodeDesc ==
                                            method.SubPaymodeDesc,
                                        onTap: () async {
                                          if (paymentGatewayChargesViewModel
                                                      .isPaymentLoading
                                                      .value ==
                                                  false &&
                                              paymentGatewayChargesViewModel
                                                      .isUpdatingPayModeCharges
                                                      .value ==
                                                  false &&
                                              paymentGatewayChargesViewModel
                                                      .isUpdatingPaymentResponse
                                                      .value ==
                                                  false) {
                                            await paymentController
                                                .selectPaymode(
                                                    paymode: method);
                                          }
                                        },
                                      ));
                                }),
                              ]),
                        Visibility(
                          visible: paymentController
                                      .selectedPaymode.value?.SubPaymodeCode !=
                                  null &&
                              paymentController
                                      .selectedPaymode.value?.SubPaymodeCode !=
                                  '',
                          child: paymentGatewayChargesViewModel
                                  .isFetchingPaymentGatewayCharges.value
                              ? Shimmer.fromColors(
                                  enabled: paymentGatewayChargesViewModel
                                      .isFetchingPaymentGatewayCharges.value,
                                  baseColor: RmiColors.primaryColor[500]!,
                                  highlightColor: RmiColors.primaryColor[100]!,
                                  period: const Duration(seconds: 1),
                                  child: WidgetUtils.rmiColumn(children: [
                                    WidgetUtils.verticalSpacer(10),
                                    ...paymentGatewayChargesViewModel
                                        .feeDetails.entries
                                        .map(
                                      (entry) => Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4.0),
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
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: RmiColors
                                                            .blackTextColor,
                                                        fontSize: 14)),
                                            WidgetUtils.text(
                                                title: '${entry.value}',
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .headlineMedium
                                                    ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: RmiColors
                                                            .blackTextColor,
                                                        fontSize: 14)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    WidgetUtils.verticalSpacer(15),
                                  ]),
                                )
                              : WidgetUtils.rmiColumn(children: [
                                  WidgetUtils.verticalSpacer(10),
                                  ...paymentGatewayChargesViewModel
                                      .feeDetails.entries
                                      .map(
                                    (entry) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4.0),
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
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: RmiColors
                                                          .blackTextColor,
                                                      fontSize: 14)),
                                          WidgetUtils.text(
                                              title: StringHelper
                                                  .formatToTwoDecimals(
                                                      value: double.parse(
                                                          '${entry.value}')),
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: RmiColors
                                                          .blackTextColor,
                                                      fontSize: 14)),
                                        ],
                                      ),
                                    ),
                                  ),
                                  WidgetUtils.verticalSpacer(10),
                                  WidgetUtils.horizontalDivider(
                                      dividerColor: RmiColors.dividerColor),
                                  WidgetUtils.verticalSpacer(10),
                                  WidgetUtils.rmiRow(
                                    mainAxisAlignMent:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      WidgetUtils.text(
                                          title: Labels.totalAmount,
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      RmiColors.blackTextColor,
                                                  fontSize: 14)),
                                      WidgetUtils.text(
                                          title: StringHelper.formatToTwoDecimals(
                                                  value: double.parse(
                                                      paymentGatewayChargesViewModel
                                                          .totalAmountForPayment
                                                          .value))
                                              .toString(),
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .headlineMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      RmiColors.blackTextColor,
                                                  fontSize: 14)),
                                    ],
                                  ),
                                  WidgetUtils.verticalSpacer(10),
                                  Visibility(
                                    visible: paymentGatewayChargesViewModel
                                            .pgChargeInclusiveExclusive.value ==
                                        "I",
                                    child: WidgetUtils.text(
                                        title:
                                            'Note : Convenience charges are included in fee amount',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500)),
                                  ),
                                  WidgetUtils.verticalSpacer(15),
                                ]),
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.gradientAppButton(
                            width: Dimensions.screenWidth(context),
                            height: 45,
                            onPressed: () async {
                              // pgChargesViewModel.uniquePaymentId.value
                              await paymentGatewayChargesViewModel
                                  .updatePayModeChargesDetails(
                                      selectedPayMode: 'U',
                                      selectedSubPaymode: paymentController
                                              .selectedPaymode
                                              .value
                                              ?.SubPaymodeCode ??
                                          '',
                                      uniquePaymentId:
                                          paymentGatewayChargesViewModel
                                              .uniquePaymentId.value);
                              /* await ddePaymentDetailsPageController
                                  .handlePayment();*/
                            },
                            isLoading: paymentGatewayChargesViewModel
                                    .isPaymentLoading.value ||
                                paymentGatewayChargesViewModel
                                    .isUpdatingPaymentResponse.value,
                            // ddeSignViewModel
                            //     .isSubmittingDDESignDoc.value ||
                            //     ddeSignViewModel.isUpdatingPaymentResponse.value,
                            enabled: (paymentController.selectedPaymode.value
                                        ?.SubPaymodeDesc.isNotEmpty ??
                                    false) &&
                                !paymentGatewayChargesViewModel
                                    .isFetchingPaymentGatewayCharges.value,
                            /*     double.parse(ddePaymentDetailsPageController
                                .totalAmount.value
                                .toString())
                                .isGreaterThan(0.0),*/
                            context: context,
                            buttonLabel: 'Pay',
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.securePaymentViaPayu(context: context),
                        WidgetUtils.verticalSpacing(20),
                        WidgetUtils.rmiCMSLogoWithText(context: context),
                      ],
                    ),
                  ),
                  WidgetUtils.verticalSpacing(40)
                ],
              ),
            );
          }
        }),
      ),
    );
  }
}
