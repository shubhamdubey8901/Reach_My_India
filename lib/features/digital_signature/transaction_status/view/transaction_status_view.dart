import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_status/viewmodel/transaction_status_controller.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/features/screenshot/controller/screenshot_controller.dart';
import 'package:reachmyindia_repo/features/share_pdf/viewmodel/share_pdf_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/helper/widgets/dotted_container/dotted_container.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class TransactionStatusView extends StatelessWidget {
  TransactionStatusView({super.key});

  var payuSuccessResponse = Get.arguments;

  final TransactionController transactionController =
      Get.put(TransactionController());

  final PdfViewModel pdfViewModel = Get.put(
    PdfViewModel(PdfRepositoryImpl(flutterLocalNotificationsPlugin)),
  );

  final SharePdfViewModel sharePdfViewModel = Get.put(
    SharePdfViewModel(),
  );

  final ScreenshotViewModel screenshotViewModel =
      Get.put(ScreenshotViewModel());

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
      body: WidgetUtils.dashboardBodyUI(
        bgColor: RmiColors.lightBgThemeColor,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        height: Dimensions.screenHeight(context),
        padding: const EdgeInsets.only(top: 20),
        context: context,
        widgetLists: payuSuccessResponse['PaymentStatus'] != null
            ? [
                RepaintBoundary(
                  key: screenshotViewModel.globalKey,
                  child: Column(
                    children: [
                      ///Appbar
                      WidgetUtils.rmiContainer(
                        height: 80,
                        margin: EdgeInsets.zero,
                        padding: const EdgeInsets.only(top: 20, left: 10),
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.zero,
                          color: RmiColors.whiteColor,
                        ),
                        width: Dimensions.screenWidth(context),
                        child: WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.assetImage(
                                imagePath: PngImagePath.logo,
                                height: 40,
                                width: 100),
                            const Spacer(),
                            WidgetUtils.assetImage(
                                imagePath: PngImagePath.cmsLogo,
                                height: 40,
                                width: 100),
                          ],
                        ),
                      ),
                      WidgetUtils.rmiContainer(
                        height: 70,
                        padding: EdgeInsets.zero,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.zero,
                          color:
                              payuSuccessResponse['PaymentStatus'] == "success"
                                  ? Colors.green
                                  : RmiColors.redColor,
                        ),
                        width: Dimensions.screenWidth(context),
                        child: WidgetUtils.rmiColumn(
                          mainAxisAlignMent: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                              title: payuSuccessResponse['PaymentStatus'] ==
                                      "success"
                                  ? "Transaction Successful"
                                  : 'Transaction Failed',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: RmiColors.whiteColor,
                                      fontSize: 16),
                            ),
                            WidgetUtils.verticalSpacing(3),
                            WidgetUtils.text(
                                title: DateTimeFormatter.formatDateForPayment(
                                    formatTime: DateTime.parse(
                                        payuSuccessResponse['TranDateTime'])),
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: RmiColors.whiteColor,
                                        fontSize: 12)),
                          ],
                        ),
                      ),
                      WidgetUtils.verticalSpacer(10),

                      ///Banner showing error
                      Visibility(
                        visible:
                            payuSuccessResponse['ErrorMessage'].toString() !=
                                "No Error",
                        child: WidgetUtils.rmiContainer(
                          margin: const EdgeInsets.all(10),
                          padding: const EdgeInsets.all(15),
                          color: RmiColors.whiteColor,
                          child: Text(
                            payuSuccessResponse['ErrorMessage'] +
                                '. If the amount was deducted, it will be reversed to your bank account shortly. Please check your payment method or try again later. If you need assistance, feel free to contact your bank or our support team',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: RmiColors.darkGreyColor,
                                    fontSize: 13),
                          ),
                        ),
                      ),

                      ///Payment details section
                      WidgetUtils.rmiContainer(
                          margin: const EdgeInsets.all(8),
                          padding: const EdgeInsets.all(15),
                          color: RmiColors.whiteColor,
                          child: WidgetUtils.rmiColumn(
                            children: [
                              Center(
                                child: WidgetUtils.text(
                                    title: payuSuccessResponse['ServiceName']
                                        .toString(),
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: RmiColors.darkGreyColor,
                                            fontSize: 14)),
                              ),
                              WidgetUtils.verticalSpacing(15),
                              WidgetUtils.rmiRow(
                                  mainAxisAlignMent: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    WidgetUtils.text(
                                        title: 'Consumer Name : '.toString(),
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: RmiColors.darkGreyColor,
                                                fontSize: 13)),
                                    WidgetUtils.text(
                                        title: payuSuccessResponse['Name']
                                            .toString(),
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: RmiColors.darkGreyColor,
                                                fontSize: 13)),
                                  ]),
                              WidgetUtils.verticalSpacing(2),
                              Visibility(
                                visible:
                                    payuSuccessResponse['Email'].toString() !=
                                        "NA",
                                child: WidgetUtils.rmiRow(
                                    mainAxisAlignMent: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      WidgetUtils.text(
                                          title: 'Email : '.toString(),
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .headlineMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      RmiColors.darkGreyColor,
                                                  fontSize: 13)),
                                      WidgetUtils.text(
                                          title: payuSuccessResponse['Email']
                                              .toString(),
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .headlineMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      RmiColors.darkGreyColor,
                                                  fontSize: 13)),
                                    ]),
                              ),
                              WidgetUtils.verticalSpacing(2),
                              WidgetUtils.rmiRow(
                                  mainAxisAlignMent: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    WidgetUtils.text(
                                        title: 'Mobile Number : '.toString(),
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: RmiColors.darkGreyColor,
                                                fontSize: 13)),
                                    WidgetUtils.text(
                                        title:
                                            '+91-${payuSuccessResponse['MobileNumber']}',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: RmiColors.darkGreyColor,
                                                fontSize: 13)),
                                  ]),
                              WidgetUtils.verticalSpacing(10),
                              CustomPaint(
                                painter: DottedLinePainter(),
                                size: const Size(double.infinity, 1),
                              ),
                              WidgetUtils.verticalSpacing(10),
                              WidgetUtils.text(
                                  title: 'Payment Details',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: RmiColors.darkGreyColor,
                                          fontSize: 13)),
                              WidgetUtils.verticalSpacing(8),
                              WidgetUtils.horizontalDivider(
                                  dividerColor: RmiColors.lightGreyColor),
                              WidgetUtils.verticalSpacing(8),
                              WidgetUtils.text(
                                  title: 'Transaction ID',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: RmiColors.highlighter,
                                          fontSize: 12)),
                              WidgetUtils.verticalSpacer(3),
                              WidgetUtils.rmiRow(
                                  mainAxisAlignMent:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    WidgetUtils.text(
                                        title: payuSuccessResponse['RMITranNo']
                                            .toString(),
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: RmiColors.darkGreyColor,
                                                fontSize: 13)),
                                    InkWell(
                                        enableFeedback: true,
                                        onTap: () {
                                          Clipboard.setData(ClipboardData(
                                              text: payuSuccessResponse[
                                                      'RMITranNo']
                                                  .toString()));
                                          WidgetUtils.showToast(
                                              message: 'Copied to clipboard!');
                                        },
                                        child: WidgetUtils.svgAssetImage(
                                            imagePath: SvgImagePath.copy,
                                            width: 18,
                                            height: 18))
                                  ]),
                              Visibility(
                                  visible:
                                      payuSuccessResponse['BankReferenceNo'] !=
                                          null,
                                  child: WidgetUtils.rmiColumn(children: [
                                    WidgetUtils.verticalSpacer(10),
                                    WidgetUtils.text(
                                        title: 'Bank ref no.',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: RmiColors.highlighter,
                                                fontSize: 12)),
                                    WidgetUtils.verticalSpacer(3),
                                    WidgetUtils.rmiRow(
                                        mainAxisAlignMent:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          WidgetUtils.text(
                                              title: payuSuccessResponse[
                                                      'BankReferenceNo']
                                                  .toString(),
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: RmiColors
                                                          .darkGreyColor,
                                                      fontSize: 13)),
                                          InkWell(
                                              enableFeedback: true,
                                              onTap: () {
                                                Clipboard.setData(ClipboardData(
                                                    text: payuSuccessResponse[
                                                            'RMITranNo']
                                                        .toString()));
                                                WidgetUtils.showToast(
                                                    message:
                                                        'Copied to clipboard!');
                                              },
                                              child: WidgetUtils.svgAssetImage(
                                                  imagePath: SvgImagePath.copy,
                                                  width: 18,
                                                  height: 18))
                                        ]),
                                    WidgetUtils.verticalSpacer(8),
                                  ])),
                              WidgetUtils.verticalSpacing(8),
                              Visibility(
                                  visible: payuSuccessResponse['PaymentMode'] !=
                                      null,
                                  child: WidgetUtils.rmiColumn(children: [
                                    WidgetUtils.text(
                                        title: 'Payment Mode',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: RmiColors.highlighter,
                                                fontSize: 12)),
                                    WidgetUtils.verticalSpacer(4),
                                    WidgetUtils.text(
                                        title: payuSuccessResponse[
                                                    'PaymentMode'] ==
                                                "NB"
                                            ? "Net Banking"
                                            : payuSuccessResponse['PaymentMode']
                                                .toString(),
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: RmiColors.darkGreyColor,
                                                fontSize: 13)),
                                    WidgetUtils.verticalSpacer(8),
                                  ])),
                              WidgetUtils.verticalSpacing(8),
                              WidgetUtils.horizontalDivider(
                                  dividerColor: RmiColors.lightGreyColor),
                              WidgetUtils.verticalSpacing(8),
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
                                              color: RmiColors.blackTextColor,
                                              fontSize: 14)),
                                  WidgetUtils.text(
                                      title: payuSuccessResponse['Amount']
                                          .toStringAsFixed(2),
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: RmiColors.blackTextColor,
                                              fontSize: 14)),
                                ],
                              ),
                            ],
                          )),
                      WidgetUtils.verticalSpacer(20),
                    ],
                  ),
                ),

                ///View activities
                Visibility(
                  visible: true,
                  //payuSuccessResponse['PaymentStatus'] == "success",
                  child: WidgetUtils.rmiRow(
                      mainAxisAlignMent:
                          payuSuccessResponse['PaymentStatus'] == "success"
                              ? MainAxisAlignment.spaceEvenly
                              : MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              right: payuSuccessResponse['PaymentStatus'] !=
                                      "success"
                                  ? 30.0
                                  : 0.0),
                          child: activitiesButton(
                              context: context,
                              title: 'View\nActivities',
                              onPressed: () {
                                Get.offNamed(RouteName.ddePendingListView);
                              },
                              svgPath: SvgImagePath.activities),
                        ),
                        Visibility(
                          visible:
                              payuSuccessResponse['PaymentStatus'] == "success",
                          child: activitiesButton(
                              context: context,
                              title: 'Download\nReceipt',
                              onPressed: () async {
                                await pdfViewModel.downloadPdf(
                                    ApiUrls.uatImageUrl +
                                        payuSuccessResponse['ReceiptPath'],
                                    StringHelper.getFileName(
                                        payuSuccessResponse['ReceiptPath']),
                                    null);
                                //ApiUrls.uatImageUrl + payuSuccessResponse['ReceiptPath']
                              },
                              svgPath: SvgImagePath.downloadReciept),
                        ),
                        activitiesButton(
                            context: context,
                            title: 'Share\nReceipt',
                            onPressed: () async {
                              if (payuSuccessResponse['PaymentStatus'] ==
                                  "success") {
                                await pdfViewModel.downloadPdfAndShare(
                                    ApiUrls.uatImageUrl +
                                        payuSuccessResponse['ReceiptPath'],
                                    'Receipt-${StringHelper.getFileName(payuSuccessResponse['ReceiptPath'])}');
                              } else {
                                await screenshotViewModel.captureScreenshot(
                                    transNo: payuSuccessResponse['RMITranNo']
                                        .toString());
                              }
                              /*await sharePdfViewModel.sharePdf(ApiUrls.uatImageUrl +
                                payuSuccessResponse['ReceiptPath'], StringHelper
                                .getFileName(
                            payuSuccessResponse['ReceiptPath']));*/
                            },
                            svgPath: SvgImagePath.shareReciept),
                      ]),
                ),

                ///NESL banner
                Visibility(
                  visible: payuSuccessResponse['PaymentStatus'] == "success",
                  child: WidgetUtils.rmiContainer(
                    padding: const EdgeInsets.all(15),
                    margin: const EdgeInsets.all(15),
                    color: RmiColors.backgroundYellow,
                    child: WidgetUtils.richTwoText(
                        text1:
                            'To complete your Digital Signature Agreement, please click below ',
                        text2: 'Continue to NESL Website',
                        text1Style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.blackColor,
                                fontSize: 12),
                        text2Style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontSize: 13)),
                  ),
                ),
                WidgetUtils.verticalSpacer(10),

                ///Powered by section
                WidgetUtils.securePaymentViaPayu(
                    context: context,
                    mainAxisAlignment: MainAxisAlignment.center),

                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Obx(() => WidgetUtils.gradientAppButton(
                        onPressed: () async {
                          if (payuSuccessResponse['PaymentStatus'] ==
                              "success") {
                            await transactionController
                                .retrieveESignLink(
                                    tranNo: payuSuccessResponse['RMITranNo']
                                        .toString())
                                .then((success) {
                              transactionController.clearDB();
                            });
                          } else {
                            await transactionController.clearDB();
                            WidgetUtils.showToast(
                                message: 'Please start a fresh Application');
                            Get.offAllNamed(PathName.rmiBottomNavigationBar);
                          }
                        },
                        buttonColor:
                            payuSuccessResponse['PaymentStatus'] == "success"
                                ? RmiColors.primaryColor
                                : RmiColors.redColor,
                        isLoading:
                            transactionController.isRetrievingESignLink.value,
                        context: context,
                        height: 45,
                        width: Dimensions.screenWidth(context),
                        enabled: true,
                        buttonLabel:
                            payuSuccessResponse['PaymentStatus'] == "success"
                                ? 'Continue to NESL Website'
                                : 'Back to dashboard',
                      )),
                ),

          WidgetUtils.rmiCMSLogoWithText(context: context),
          WidgetUtils.verticalSpacer(10),
              ]
            : [WidgetUtils.showLoadingIndicator()],
      ),
    );
  }

  Widget activitiesButton(
      {required BuildContext context,
      required String svgPath,
      required String title,
      required VoidCallback onPressed}) {
    return InkWell(
      onTap: onPressed,
      child: WidgetUtils.rmiColumn(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetUtils.svgAssetImage(imagePath: svgPath, height: 40),
            WidgetUtils.verticalSpacing(8),
            WidgetUtils.text(
                title: title,
                textAlign: TextAlign.center,
                textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontSize: 14,
                    color: RmiColors.darkGreyColor,
                    fontWeight: FontWeight.w400))
          ]),
    );
  }
}
