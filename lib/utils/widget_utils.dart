import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/article_model/article_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/model/custom_toggle_controller.dart';
import 'package:reachmyindia_repo/features/loading_overlay/view/loading_overlay_view.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/helper/widgets/dotted_container/dotted_container.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import '../routing/route_constants.dart';
import 'app_colors.dart';
import 'constants.dart';
import 'dimensions.dart';
import 'enums.dart';
import 'text_styles.dart';
import 'package:pdfrx/pdfrx.dart' as pdfr;
import 'package:http/http.dart' as http;

class WidgetUtils {
  static showNoInternetPopUp() {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.8,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.offAllNamed(RouteName.splashScreen);
                      },
                      child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.close, height: 40, width: 40),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Please check your internet',
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  WidgetUtils.verticalSpacing(20),
                  AnimatedScale(
                    scale: 1.2,
                    duration: const Duration(milliseconds: 3500),
                    child: SvgPicture.asset(SvgImagePath.timeout),
                  ),
                  WidgetUtils.verticalSpacing(20),
                  Text(
                    'Waiting For Connection\nPlease Reload',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () {
                      Get.offAllNamed(RouteName.splashScreen);
                    },
                    height: 45,
                    minWidth: 250,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Reload',
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: RmiColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static securePaymentViaPayu(
      {MainAxisAlignment? mainAxisAlignment, required BuildContext context}) {
    return WidgetUtils.rmiRow(
        mainAxisAlignMent: mainAxisAlignment ?? MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          WidgetUtils.svgAssetImage(
              imagePath: SvgImagePath.lock, width: 15, height: 13),
          WidgetUtils.horizontalSpacing(5),
          WidgetUtils.text(
              title: 'Secure payment via',
              textStyle: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 12, color: RmiColors.greyColor)),
          WidgetUtils.horizontalSpacing(3),
          WidgetUtils.svgAssetImage(
              imagePath: SvgImagePath.payuLogo1, height: 18, width: 20),
        ]);
  }

  static showRequestTimeoutPopUp() {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.8,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.offAllNamed(RouteName.splashScreen);
                      },
                      child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.close, height: 40, width: 40),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Poor Connection',
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  WidgetUtils.verticalSpacing(20),
                  AnimatedScale(
                    scale: 1.2,
                    duration: const Duration(milliseconds: 3500),
                    child: SvgPicture.asset(SvgImagePath.timeout),
                  ),
                  WidgetUtils.verticalSpacing(20),
                  Text(
                    'Waiting For Connection\nPlease Reload',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () {
                      Get.offAllNamed(RouteName.rmiBottomNavigationBar);
                    },
                    height: 45,
                    minWidth: 250,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Reload',
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: RmiColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showUnAuthorisedPopUp() {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.8,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.offAllNamed(RouteName.mobileAuthenticationView);
                      },
                      child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.close, height: 40, width: 40),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Unauthorised!',
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  WidgetUtils.verticalSpacing(20),
                  AnimatedScale(
                    scale: 1.2,
                    duration: const Duration(milliseconds: 3500),
                    child: SvgPicture.asset(
                      SvgImagePath.close1,
                      height: 80,
                    ),
                  ),
                  WidgetUtils.verticalSpacing(30),
                  Text(
                    'Please login to continue',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () {
                      Get.back();
                      Get.back();
                    },
                    height: 45,
                    minWidth: 250,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Close',
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: RmiColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showDDEPendingPopup({
    required String tranNo,
    required String tranDate,
    required String serviceName,
    required String eStampOrEsign,
    required String State,
    required String TotalAmount,
    required String EsignStatus,
    required VoidCallback onButtonPress,
    required VoidCallback onCloseButtonPress,
  }) {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.9,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => onCloseButtonPress(),
                      child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.close, height: 30, width: 30),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                  Text(
                    'You have an Pending digital signature task.\nContinue now?',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  WidgetUtils.verticalSpacing(10),

                  ///Transaction no
                  WidgetUtils.rmiRow(
                    children: [
                      Text(
                        'Transaction no : ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        tranNo,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  WidgetUtils.verticalSpacing(5),

                  ///eStampOrEsign
                  WidgetUtils.rmiRow(
                    children: [
                      Text(
                        'eStamp Or eSign : ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        eStampOrEsign,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  WidgetUtils.verticalSpacing(5),

                  ///State
                  WidgetUtils.rmiRow(
                    children: [
                      Text(
                        'State : ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        State,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  WidgetUtils.verticalSpacing(5),

                  ///EsignStatus
                  WidgetUtils.rmiRow(
                    children: [
                      Text(
                        'eSign Status : ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        EsignStatus,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  WidgetUtils.verticalSpacing(5),

                  ///Total Amount paid
                  WidgetUtils.rmiRow(
                    children: [
                      Text(
                        'Total Amount paid : ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        ' Rs.${StringHelper.formatToTwoDecimals(value: double.parse(TotalAmount))}/-',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  WidgetUtils.verticalSpacing(5),

                  ///Last updated date
                  WidgetUtils.rmiRow(
                    children: [
                      Text(
                        'Last updated : ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        DateTimeFormatter.formatDateForPayment(
                            formatTime: DateTime.parse(
                                DateTimeFormatter.formatToIso(
                                    dateString: tranDate))),
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: RmiColors.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () => onButtonPress(),
                    height: 45,
                    minWidth: double.infinity - 40,
                    color: RmiColors.buttonColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Continue',
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: RmiColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showPopUp({required String title, required BuildContext context}) {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.9,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Terms & conditions',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: RmiColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  WidgetUtils.verticalSpacing(10),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  const Spacer(),
                  WidgetUtils.rmiRow(
                      mainAxisAlignMent: MainAxisAlignment.center,
                      children: [
                        WidgetUtils.assetImage(
                            imagePath: PngImagePath.neslLogo,
                            height: 40,
                            width: 60),
                        WidgetUtils.horizontalSpacer(10),
                        WidgetUtils.svgAssetImage(
                            imagePath: SvgImagePath.cmsLogo,
                            height: 35,
                            width: 30),
                      ]),
                  WidgetUtils.verticalSpacing(
                    (Dimensions.screenWidth(context) <= 360 &&
                            Dimensions.screenHeight(context) <= 592)
                        ? 0
                        : 15,
                  ),
                  MaterialButton(
                    onPressed: () {
                      Get.back();
                    },
                    height: (Dimensions.screenWidth(context) <= 360 &&
                            Dimensions.screenHeight(context) <= 592)
                        ? 35
                        : 50,
                    minWidth: double.infinity,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Continue',
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                            fontSize: (Dimensions.screenWidth(context) <= 360 &&
                                    Dimensions.screenHeight(context) <= 592)
                                ? 12
                                : 14,
                            color: RmiColors.whiteColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(
                    (Dimensions.screenWidth(context) <= 360 &&
                            Dimensions.screenHeight(context) <= 592)
                        ? 3
                        : 5,
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showPDFPopUp(
      {required String filePath, required BuildContext context}) async {
    var isValidPDF = false.obs;
    if (filePath != null && filePath.isNotEmpty) {
      debugPrint(StringHelper.replaceDoubleSlash(filePath));
    }
    try {
      final response = await http.head(Uri.parse(filePath));
      isValidPDF.value = response.statusCode == 200;
    } catch (e) {
      isValidPDF.value = false;
    }

    return showBottomSheet1(
        isDismissable: true,
        enableDrag: true,
        isScrollControlled: true,
        bottomSheetContent: Container(
          height: Dimensions.screenHeight(context) * 0.75,
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 1,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          filePath.isEmpty || filePath == null
                              ? WidgetUtils.networkImage(
                                  imagePath: NetworkImagePath.noImageFound,
                                  height:
                                      Dimensions.screenHeight(context) * 0.55,
                                  width: Dimensions.screenWidth(context) * 0.9,
                                )
                              : isValidPDF.value
                                  ? SizedBox(
                                      height: (Dimensions.screenWidth(
                                                      context) <=
                                                  360 &&
                                              Dimensions.screenHeight(
                                                      context) <=
                                                  592)
                                          ? Dimensions.screenHeight(context) *
                                              0.56
                                          : Dimensions.screenHeight(context) *
                                              0.57,
                                      width: Dimensions.screenWidth(context),
                                      child: pdfr.PdfViewer.uri(
                                        Uri.parse(
                                            StringHelper.replaceDoubleSlash(
                                                filePath)),
                                      ),
                                    )
                                  : WidgetUtils.networkImage(
                                      imagePath: NetworkImagePath.noImageFound,
                                      height: Dimensions.screenHeight(context) *
                                          0.55,
                                      width:
                                          Dimensions.screenWidth(context) * 0.9,
                                    )
                        ],
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                  MaterialButton(
                    onPressed: () {
                      Get.back();
                    },
                    height: 50,
                    minWidth: double.infinity,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Close',
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: RmiColors.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showPDFFilePopUp(
      {required String filePath, required BuildContext context}) {
    return showBottomSheet1(
        isDismissable: true,
        enableDrag: true,
        isScrollControlled: true,
        bottomSheetContent: Container(
          height: Dimensions.height(context, 0.8),
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 1,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        filePath.isEmpty || filePath == null
                            ? WidgetUtils.networkImage(
                                imagePath: NetworkImagePath.noImageFound,
                                height: Dimensions.screenHeight(context) * 0.55,
                                width: Dimensions.screenWidth(context) * 0.9,
                              )
                            : SizedBox(
                                height: Dimensions.screenHeight(context) * 0.8 -
                                    100,
                                width: Dimensions.screenWidth(context),
                                child: pdfr.PdfViewer.file(filePath)),
                      ],
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                  MaterialButton(
                    onPressed: () {
                      Get.back();
                    },
                    height: 50,
                    minWidth: double.infinity,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Close',
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: RmiColors.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showServerErrorPopUp(
      {required VoidCallback onPressed, String? errorMessage}) {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.9,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  WidgetUtils.verticalSpacing(20),
                  AnimatedScale(
                    scale: 1.0,
                    duration: const Duration(milliseconds: 3500),
                    child: WidgetUtils.assetImage(
                        imagePath: PngImagePath.serverIssue),
                  ),
                  WidgetUtils.verticalSpacing(20),
                  Text(
                    errorMessage ??
                        'We are currently experiencing server issues. ',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  WidgetUtils.verticalSpacing(20),
                  Text(
                    'If the amount has been debited, please note that your refund is being processed and will be credited shortly. Rest assured, your money is safe with us.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  WidgetUtils.rmiColumn(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        WidgetUtils.text(
                            title: 'Powered by',
                            textStyle: GoogleFonts.plusJakartaSans(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: RmiColors.lightGray)),
                        WidgetUtils.verticalSpacer(5),
                        WidgetUtils.rmiRow(
                            mainAxisAlignMent: MainAxisAlignment.center,
                            children: [
                              //Remove this
                              /*     WidgetUtils.assetImage(
                                  imagePath: NetworkImagePath.payuLogo,
                                  height: 25,
                                  width: 40),*/
                              WidgetUtils.horizontalSpacer(10),
                              WidgetUtils.svgAssetImage(
                                  imagePath: SvgImagePath.cmsLogo,
                                  height: 25,
                                  width: 40),
                            ])
                      ]),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () => onPressed(),
                    height: 45,
                    minWidth: double.infinity - 40,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Dashboard',
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: RmiColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static showNoInternetPopUp1() {
    return showBottomSheet1(
        isDismissable: false,
        enableDrag: false,
        isScrollControlled: false,
        bottomSheetContent: Container(
          margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: topLeftAndRightCircularShape(),
          ),
          child: FractionallySizedBox(
            heightFactor: 0.8,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.close, height: 40, width: 40),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Please check your internet',
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  WidgetUtils.verticalSpacing(20),
                  AnimatedScale(
                    scale: 1.2,
                    duration: const Duration(milliseconds: 3500),
                    child: SvgPicture.asset(SvgImagePath.timeout),
                  ),
                  WidgetUtils.verticalSpacing(20),
                  Text(
                    'Waiting For Connection\nPlease Reload',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: RmiColors.darkGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () {
                      Get.back();
                    },
                    height: 45,
                    minWidth: 250,
                    color: RmiColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: WidgetUtils.text(
                      title: 'Reload',
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: RmiColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  WidgetUtils.verticalSpacing(10),
                ],
              ),
            ),
          ),
        ));
  }

  static Future showBottomSheet1(
      {required Widget bottomSheetContent,
      bool? isDismissable,
      bool? enableDrag,
      bool? isScrollControlled,
      double? elevation}) {
    return Get.bottomSheet(
      bottomSheetContent,
      isScrollControlled: isScrollControlled ?? true,
      enableDrag: enableDrag ?? true,
      persistent: true,
      backgroundColor: RmiColors.transparent,
      elevation: elevation ?? 2,
      shape: RoundedRectangleBorder(
          borderRadius: WidgetUtils.topLeftAndRightCircularShape()),
      ignoreSafeArea: false,
      isDismissible: isDismissable ?? true,
    );
  }

  static Text text(
      {String? title,
      TextStyle? textStyle,
      TextAlign? textAlign,
      int? maxLines}) {
    return Text(
      title!,
      maxLines: maxLines ?? 20,
      textAlign: textAlign ?? TextAlign.start,
      style: textStyle,
      overflow: TextOverflow.ellipsis,
      softWrap: true,
    );
  }

  static void closeKeyboard({required BuildContext context}) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      currentFocus.unfocus();
    }
  }

  static dismissKeyboard() {
    final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
    if (bottomInset > 0) {
      Get.back();
    }
  }

  static Text titleBoldText(
      {required BuildContext context,
      required String title,
      double? fontSize}) {
    return WidgetUtils.text(
        title: title,
        textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600, fontSize: fontSize ?? 13.5));
  }

  static Widget showLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(
        color: RmiColors.bgColor,
      ),
    );
  }

  static SizedBox verticalSpacing(double height) {
    return SizedBox(
      height: height,
    );
  }

  static Widget dashedLineDivider() {
    return CustomPaint(
      painter: DottedLinePainter(),
      size: const Size(double.infinity, 1),
    );
  }

  static Pinput otpTextField(
      {required TextEditingController otpController,
      required bool enabled,
      required ValueChanged<String> onChanged,
      required BuildContext context}) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: Theme.of(context)
          .textTheme
          .headlineMedium!
          .copyWith(color: RmiColors.primaryColor, fontSize: 19),
      decoration: BoxDecoration(
        color: RmiColors.whiteColor,
        border: Border.all(color: RmiColors.primaryColor.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(8),
      ),
    );
    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: RmiColors.whiteColor,
        border: Border.all(color: RmiColors.primaryColor, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
    );
    final submittedPinTheme = defaultPinTheme.copyWith(
        decoration: BoxDecoration(
      color: RmiColors.whiteColor,
      border: Border.all(color: RmiColors.primaryColor, width: 2),
      borderRadius: BorderRadius.circular(8),
    ));
    return Pinput(
        controller: otpController,
        enabled: enabled,
        length: 6,
        showCursor: true,
        defaultPinTheme: defaultPinTheme,
        focusedPinTheme: focusedPinTheme,
        submittedPinTheme: submittedPinTheme,
        onChanged: onChanged);
  }

  static Card cardWithTrailingAndLeading(
      {required String imagePath,
      required String title,
      required VoidCallback onTap}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: ListTile(
        leading: Image.asset(
          imagePath,
          width: 25, // Adjust the width and height as needed
          height: 25,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            WidgetUtils.text(title: title),
            Icon(
              Icons.arrow_forward_ios,
              size: RmiSpecification.iconSizeS,
            )
          ],
        ),
        onTap: () => onTap,
      ),
    );
  }

  static Container rmiDropdown(
      {required List<String> dataList,
      required ValueChanged<String?> onChanged,
      required String selectedValue,
      TextStyle? textStyle,
      required BuildContext context}) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: RmiColors.borderColor, width: 1)),
      child: DropdownButton<String>(
        icon: WidgetUtils.svgAssetImage(
            imagePath: SvgImagePath.arrowCircle, height: 20, width: 20),
        alignment: Alignment.centerRight,
        isDense: true,
        borderRadius: BorderRadius.circular(10),
        isExpanded: true,
        underline: const SizedBox.shrink(),
        value: selectedValue,
        items: dataList
            .toSet()
            .map((state) => DropdownMenuItem<String>(
                value: state,
                child: WidgetUtils.text(
                    title: state,
                    textStyle: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontSize: 13))))
            .toList(),
        onChanged: (value) => onChanged(value),
      ),
    );
  }

  static rmiDynamicDropdown<T>({
    required T? selectedValue,
    required List<T> items,
    required String hint,
    required ValueChanged<T?> onChanged,
    required Widget Function(T) itemBuilder,
    required BuildContext context,
    TextStyle? textStyle,
  }) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: RmiColors.borderColor, width: 1)),
      child: Obx(() => DropdownButton<T>(
            icon: WidgetUtils.svgAssetImage(
                imagePath: SvgImagePath.arrowCircle, height: 20, width: 20),
            alignment: Alignment.centerLeft,
            isDense: false,
            hint: WidgetUtils.text(
                title: hint,
                maxLines: 3,
                textStyle: textStyle ??
                    Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10.5,
                        overflow: TextOverflow.visible,
                        fontWeight: FontWeight.w600,
                        color: RmiColors.lightBlackColor)),
            borderRadius: BorderRadius.circular(10),
            isExpanded: true,
            underline: const SizedBox.shrink(),
            value: selectedValue,
            items: items.map((item) {
              return DropdownMenuItem<T>(value: item, child: itemBuilder(item));
            }).toList(),
            onChanged: onChanged,
          )),
    );
  }

  static Divider horizontalDivider({
    Color? dividerColor,
  }) {
    return Divider(
      height: 1,
      color: dividerColor ?? RmiColors.greyColor.withOpacity(0.3),
    );
  }

  static Widget verticalDivider(BuildContext context) {
    return WidgetUtils.text(
        title: '|',
        textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: RmiColors.greyColor.withOpacity(0.3),
            fontWeight: FontWeight.w500,
            fontSize: RmiFontSize.fontSizeL));
  }

  static SizedBox horizontalSpacing(double? width) {
    return SizedBox(
      width: width ?? 0,
    );
  }

  static Container verifiedContainer(
      {required BuildContext context,
      required VerificationStatus verificationStatus,
      required String? authType}) {
    return Container(
      height: 45,
      padding: const EdgeInsets.only(left: 15, right: 15),
      width: Dimensions.screenWidth(context),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
              color: verificationStatus == VerificationStatus.notStarted
                  ? RmiColors.primaryColor
                  : verificationStatus == VerificationStatus.inProgress
                      ? RmiColors.bgColor
                      : RmiColors.greenColor,
              width: 1)),
      child: WidgetUtils.rmiRow(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetUtils.text(
                title: authType == Labels.mobile
                    ?

                    ///mobile
                    verificationStatus == VerificationStatus.notStarted
                        ? Labels.verifyYourMobile
                        : verificationStatus == VerificationStatus.inProgress
                            ? Labels.verifyingMobile
                            : Labels.mobileVerified
                    : verificationStatus == VerificationStatus.notStarted
                        ? Labels.verifyYourEmail
                        : verificationStatus == VerificationStatus.inProgress
                            ? Labels.verifyingEmail
                            : Labels.emailVerified,
                textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: verificationStatus == VerificationStatus.notStarted
                        ? RmiColors.primaryColor
                        : verificationStatus == VerificationStatus.inProgress
                            ? RmiColors.bgColor
                            : RmiColors.greenColor)),
            const Spacer(),
            Icon(
              verificationStatus == VerificationStatus.notStarted
                  ? Icons.warning_amber
                  : verificationStatus == VerificationStatus.inProgress
                      ? Icons.access_time
                      : Icons.check_circle,
              size: RmiSpecification.iconSizeS,
              color: verificationStatus == VerificationStatus.notStarted
                  ? RmiColors.primaryColor
                  : verificationStatus == VerificationStatus.inProgress
                      ? RmiColors.bgColor
                      : RmiColors.greenColor,
            )
          ]),
    );
  }

  static rmiAuthScaffold(
      {required BuildContext context,
      required List<Widget> widgetLists,
      String? title,
      double? topPadding,
      EdgeInsets? padding,
      BoxDecoration? boxDecoration,
      Widget? child}) {
    return Scaffold(
        body: Container(
            height: Dimensions.screenHeight(context),
            width: Dimensions.screenWidth(context),
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    PngImagePath.greenBackground,
                  ),
                  fit: BoxFit.cover),
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 40, horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        child ??
                            Image.asset(
                              WebpImagePath.logoWhite,
                              height: 35,
                            ),
                        Dimensions.keyBoardHeight(context) > 0
                            ? WidgetUtils.verticalSpacing(
                                Dimensions.screenHeight(context) * 0.14)
                            : WidgetUtils.verticalSpacing(
                                Dimensions.screenHeight(context) * 0.16),
                        Row(
                          children: [
                            ///Back icon
                            /*                        IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: RmiColors.whiteColor,
                      ),
                      onPressed: () {},
                    ),
                    WidgetUtils.horizontalSpacing(15),*/
                            WidgetUtils.text(
                                title: title ?? 'Create an Account',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineLarge
                                    ?.copyWith(color: RmiColors.whiteColor)),
                          ],
                        ),
                        WidgetUtils.verticalSpacing(
                            Dimensions.screenHeight(context) * 0.01),
                      ],
                    ),
                  ),
                  Expanded(
                      child: Container(
                          padding: padding ??
                              EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                  bottom: 10,
                                  top: Dimensions.keyBoardHeight(context) != 0
                                      ? 10
                                      : topPadding ?? 50),
                          decoration: boxDecoration ??
                              BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: WidgetUtils
                                      .topLeftAndRightCircularShape()),
                          child: WidgetUtils.rmiColumn(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignMent: MainAxisAlignment.start,
                              children: widgetLists)))
                ])));
  }

  static ExpansionTile expansionTile(
      {required String title,
      required String body,
      required BuildContext context}) {
    return ExpansionTile(
      collapsedBackgroundColor: RmiColors.primaryColor.withOpacity(0.05),
      backgroundColor: RmiColors.primaryColor.withOpacity(0.05),
      childrenPadding: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: WidgetUtils.text(
              title: body, textStyle: Theme.of(context).textTheme.bodyMedium),
        )
      ],
    );
  }

  static Future showBottomSheet(
      {required Widget bottomSheetContent,
      bool? isDismissable,
      double? elevation}) {
    return Get.bottomSheet(
      bottomSheetContent,
      persistent: true,
      backgroundColor: RmiColors.transparent,
      elevation: elevation ?? 2,
      shape: RoundedRectangleBorder(
          borderRadius: WidgetUtils.topLeftAndRightCircularShape()),
      ignoreSafeArea: false,
      isDismissible: isDismissable ?? true,
    );

/*      showModalBottomSheet(
        isDismissible: isDismissable ?? false,
        elevation: elevation ?? 0,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) {
          return Container(
              height: bottomSheetHeight ?? 200,
              decoration: BoxDecoration(
                  color: Colors.white54,
                  borderRadius: BorderRadius.circular(10)),
              width: Dimensions.screenWidth(context) / 1.9,
              child: body);
        });*/
  }

  static BorderRadius topLeftAndRightCircularShape() {
    return const BorderRadius.only(
        topLeft: Radius.circular(10), topRight: Radius.circular(10));
  }

  static BorderRadius bottomLeftAndRightCircularShape() {
    return const BorderRadius.only(
        bottomRight: Radius.circular(20), bottomLeft: Radius.circular(20));
  }

  static Widget appButton(
      {required VoidCallback onPressed,
      required BuildContext context,
      required String buttonLabel,
      ShapeBorder? shape,
      required Color? color,
      bool? disabled,
      bool? isLoading,
      bool? isTinyButton,
      double? height,
      double? elevation,
      EdgeInsets? padding,
      TextStyle? buttonLabelStyle,
      double? width}) {
    return isLoading == true
        ? isTinyButton == true
            ? const SizedBox(
                height: 25,
                width: 25,
                child: CircularProgressIndicator(
                  color: RmiColors.bgColor,
                ),
              )
            : const Padding(
                padding: EdgeInsets.all(5.0),
                child: CircularProgressIndicator(
                  color: RmiColors.bgColor,
                ),
              )
        : MaterialButton(
            onPressed: onPressed,
            shape: shape ?? const StadiumBorder(),
            color: disabled == true ? color?.withOpacity(0.3) : color,
            height: height ?? 45.0,
            minWidth: width ?? 150,
            elevation: elevation ?? 0.0,
            padding: padding ?? EdgeInsets.zero,
            child: Center(
              child: Text(
                buttonLabel ?? '',
                style: buttonLabelStyle ??
                    Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontSize: 15, color: RmiColors.whiteColor),
              ),
            ),
          );
  }

  static Widget gradientAppButton(
      {required VoidCallback onPressed,
      required String buttonLabel,
      ShapeBorder? shape,
      required bool enabled,
      bool? hideButton,
      required bool isLoading,
      double? height,
      double? borderRadius,
      EdgeInsets? padding,
      TextStyle? buttonLabelStyle,
      double? width,
      Color? buttonColor,
      IconData? prefixButtonIcon,
      IconData? suffixButtonIcon,
      required BuildContext context}) {
    return InkWell(
      onTap: () => isLoading
          ? () {}
          : enabled
              ? onPressed()
              : () {},
      child: Container(
          height: hideButton == true
              ? 0
              :
              // height ??
              50.0,
          width: hideButton == true
              ? 0
              : isLoading
                  ? Dimensions.screenWidth(context)
                  : width ?? 165,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: buttonColor ?? RmiColors.primaryColor,
              borderRadius: BorderRadius.circular(borderRadius ?? 10),
              boxShadow: WidgetUtils.containerShadow(),
              gradient: buttonColor == null
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      stops: const [0.1, 0.9],
                      colors: enabled == true
                          ? [RmiColors.buttonColor, RmiColors.buttonColor]
                          : [
                              RmiColors.buttonColor.withOpacity(0.2),
                              RmiColors.buttonColor.withOpacity(0.2)
                            ])
                  : null),
          child: isLoading
              ? Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: CircularProgressIndicator(
                    color: RmiColors.whiteColor.withOpacity(0.7),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Icon(
                            prefixButtonIcon,
                            color: RmiColors.blackColor,
                            size: RmiSpecification.iconSizeS,
                          ) ??
                          const SizedBox(),
                    ),
                    WidgetUtils.text(
                      title: buttonLabel ?? '',
                      textAlign: TextAlign.center,
                      textStyle: buttonLabelStyle ??
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: RmiColors.whiteColor, fontSize: 14),
                    ),
                    WidgetUtils.horizontalSpacing(5),
                    Icon(
                          suffixButtonIcon,
                          color: RmiColors.whiteColor,
                          size: RmiSpecification.iconSizeS,
                        ) ??
                        const SizedBox()
                  ],
                )),
    );
  }

  static Container circularContainer(
      {double? height,
      double? width,
      Widget? child,
      Color? color,
      DecorationImage? image,
      Color? borderColor,
      double? borderWidth}) {
    return Container(
      height: height ?? 40,
      width: width ?? 40,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color ?? RmiColors.whiteColor,
          border: borderColor != null
              ? Border.all(color: borderColor, width: borderWidth ?? 2)
              : null,
          boxShadow: WidgetUtils.containerShadow(),
          image: image ?? null),
      alignment: Alignment.center,
      child: child ?? const SizedBox(),
    );
  }

  static Container rectangularContainer({
    double? height,
    double? width,
    Widget? child,
    Color? color,
    BorderRadius? borderRadius,
    DecorationImage? image,
    Color? borderColor,
    double? borderWidth,
    EdgeInsets? padding,
    EdgeInsets? margin,
    Alignment? alignment,
  }) {
    return Container(
      padding: padding ?? const EdgeInsets.all(12),
      height: height ?? 40,
      width: width ?? 40,
      margin: margin ?? EdgeInsets.zero,
      decoration: BoxDecoration(
          color: color ?? RmiColors.whiteColor,
          border: borderColor != null
              ? Border.all(color: borderColor, width: borderWidth ?? 1)
              : null,
          borderRadius: borderRadius ?? BorderRadius.circular(10),
          boxShadow: WidgetUtils.containerShadow(),
          image: image ?? null),
      alignment: alignment ?? Alignment.center,
      child: child ?? const SizedBox(),
    );
  }

  static TextField appTextField({
    TextStyle? labelStyle,
    TextStyle? hintStyle,
    bool? obscured,
    TextInputType? keyboardType,
    TextEditingController? controller,
    bool? enabled,
    bool? autoFocus,
    FocusNode? focusNode,
    String? errorMessage,
    String? hintText,
    double? cursorHeight,
    double? errorFontSize,
    String? labelText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? prefixText,
    TextCapitalization? textCapitalization,
    List<TextInputFormatter>? inputFormatter,
    required BuildContext context,
    required ValueChanged<String> onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    VoidCallback? onTap,
    int? maxLines,
    int? maxLength,
    TextStyle? errorTextStyle,
    TextStyle? floatingLabelStyle,
  }) {
    return TextField(
      autofocus: autoFocus ?? false,
      obscureText: obscured ?? false,
      maxLength: maxLength ?? 300,
      onEditingComplete: onEditingComplete ??
          () {
            WidgetUtils.closeKeyboard(context: context);
          },
      onSubmitted: onSubmitted,
      maxLines: maxLines ?? 1,
      keyboardType: keyboardType ?? TextInputType.text,
      scrollPadding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      inputFormatters: inputFormatter ?? [],
      style: labelStyle ??
          Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 12),
      controller: controller,
      textCapitalization: textCapitalization ?? TextCapitalization.sentences,
      cursorHeight: cursorHeight ?? RmiSpecification.cursorHeight,
      cursorColor: RmiColors.cursorColor,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(8),
        enabled: enabled ?? true,
        counterText: "",
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: labelText ?? '',
        floatingLabelStyle:
            floatingLabelStyle ?? Theme.of(context).textTheme.labelLarge!,
        focusedBorder: WidgetUtils.textFieldFocusedBorder(),
        border: WidgetUtils.textFieldFocusedBorder(),
        focusedErrorBorder: WidgetUtils.errorTextFieldBorder(),
        enabledBorder: WidgetUtils.textFieldFocusedBorder(),
        errorBorder: WidgetUtils.errorTextFieldBorder(),
        errorMaxLines: 3,
        hintText: hintText ?? "",
        errorText: errorMessage,
        suffixIcon: suffixIcon ?? null,
        prefixIcon: prefixIcon ?? null,
        prefixText: prefixText ?? null,
        prefixStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: RmiColors.primaryColor, fontSize: RmiFontSize.fontSizeL),
        labelStyle: labelStyle ??
            Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 14),
        hintStyle: hintStyle ??
            Theme.of(context).textTheme.labelLarge?.copyWith(
                color: RmiColors.greyColor.withOpacity(0.8), fontSize: 13),
        errorStyle: errorTextStyle ??
            Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: RmiColors.errorTextColor,
                fontSize: errorFontSize ?? RmiSpecification.errorTextSize),
        disabledBorder: WidgetUtils.textFieldFocusedBorder(),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 30,
          minHeight: 30,
        ),
      ),
      enabled: enabled ?? true,
      focusNode: focusNode,
      onChanged: onChanged,
      onTap: onTap,
    );
  }

  static OutlineInputBorder textFieldBorder() {
    return OutlineInputBorder(
        borderSide: BorderSide(color: RmiColors.blueTextFieldFocusColor));
  }

  static OutlineInputBorder textFieldEnabledBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: RmiColors.blueTextFieldFocusColor));
  }

  static OutlineInputBorder textFieldFocusedBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: RmiColors.blueTextFieldFocusColor,
        ));
  }

  static OutlineInputBorder errorTextFieldBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: RmiColors.errorTextColor));
  }

  static void fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode nextFocus) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static showSnackbar(
      {String? title,
      IconData? icon,
      required String description,
      SnackPosition? snackPosition}) {
    return Get.snackbar(title ?? 'Alert', description ?? "",
        snackPosition: snackPosition ?? SnackPosition.BOTTOM,
        colorText: RmiColors.primaryColor,
        duration: const Duration(seconds: 3),
        boxShadows: [
          BoxShadow(
              color: Colors.grey.shade600, spreadRadius: 1, blurRadius: 15)
        ],
        backgroundColor: RmiColors.whiteColor,
        icon: Icon(
          icon ?? Icons.error,
          color: RmiColors.primaryColor,
          size: RmiSpecification.iconSizeS,
        ),
        margin: const EdgeInsets.all(15),
        snackStyle: SnackStyle.FLOATING);
  }

  static textFieldPlaceHoder(
      {required String title,
      IconData? iconData,
      TextStyle? titleStyle,
      bool? isMandatory,
      double? spacing,
      required BuildContext context,
      MainAxisAlignment? mainAxisAlignment}) {
    return Row(
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      children: [
        iconData != null
            ? Icon(
                iconData,
                color: RmiColors.blackColor,
                size: RmiSpecification.textFieldLabelIconSize,
              )
            : const SizedBox(),
        WidgetUtils.horizontalSpacing(spacing ?? 5),
        WidgetUtils.text(
            title: title,
            textStyle: titleStyle ??
                Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w500)),
        WidgetUtils.horizontalSpacing(5),
        isMandatory == true
            ? WidgetUtils.text(
                title: '*',
                textStyle: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: RmiColors.errorTextColor))
            : const SizedBox()
      ],
    );
  }

  static assetImage({
    required String imagePath,
    double? height,
    double? width,
  }) {
    return Image.asset(
      imagePath,
      height: height ?? 100.0,
      width: width ?? 100.00,
    );
  }

  static svgAssetImage({
    required String imagePath,
    double? height,
    double? width,
  }) {
    return SvgPicture.asset(
      imagePath,
      height: height ?? 55.0,
      width: width ?? 55.00,
    );
  }

  static networkImage({
    required String imagePath,
    double? height,
    double? width,
  }) {
    return Image.network(
      imagePath,
      height: height ?? 100.0,
      width: width ?? 100.00,
    );
  }

  static showToast({required String message}) {
    return Fluttertoast.showToast(
        msg: message,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: RmiColors.blackColor);
  }

  static Future<bool> onWillPopNavigateToDashboard(BuildContext context) async {
    return await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: WidgetUtils.text(
                title: "Exit App",
                textStyle: Theme.of(context).textTheme.titleMedium),
            content: WidgetUtils.text(
                title: "Are you sure you want to leave?",
                textStyle: Theme.of(context).textTheme.titleMedium),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text("No"),
              ),
              TextButton(
                onPressed: () => Get.toNamed(RouteName.rmiBottomNavigationBar),
                child: Text("Yes"),
              ),
            ],
          ),
        ) ??
        false;
  }

  static Future<bool> onWillPopCloseApp(BuildContext context) async {
    return await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: WidgetUtils.text(
                title: "Exit App",
                textStyle: Theme.of(context).textTheme.titleMedium),
            content: WidgetUtils.text(
                title: "Are you sure you want to leave?",
                textStyle: Theme.of(context).textTheme.titleMedium),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text("No"),
              ),
              TextButton(
                onPressed: () => SystemNavigator.pop(),
                child: const Text("Yes"),
              ),
            ],
          ),
        ) ??
        false;
  }

  static Future<bool> restrictOnWillPop(BuildContext context) async {
    return false;
  }

  static svgIconTextPlaceHolder(
      {required String title,
      required String svgImagePath,
      required BuildContext context,
      double? fontSize,
      //Added by Shubham
      double? height,
      double? width}) {
    return WidgetUtils.rmiRow(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          WidgetUtils.svgAssetImage(
              imagePath: svgImagePath,
              height: height ?? 20,
              width: width ?? 25),
          WidgetUtils.horizontalSpacing(10),
          WidgetUtils.text(
              textAlign: TextAlign.center,
              title: title,
              textStyle: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontSize: fontSize ?? RmiSpecification.iconSizeS)),
        ]);
  }

  static Widget rmiCheckBox(
      {required bool checkBoxValue,
      required Function(bool?) onChanged,
      Color? activeColor,
      Color? checkColor}) {
    return Transform.scale(
      scale: 1.4,
      child: Checkbox(
        value: checkBoxValue,
        side: const BorderSide(color: RmiColors.blackColor, width: 1),
        tristate: true,
        activeColor: activeColor ?? RmiColors.primaryColor,
        checkColor: checkColor ?? RmiColors.whiteColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: RmiColors.primaryColor, width: 1),
          borderRadius: BorderRadius.circular(2), // Rounded corners
        ),
        onChanged: onChanged,
      ),
    );
  }

  static AppBar rmiAppbar(
      {Widget? leading,
      required Widget titleWidget,
      double? toolbarHeight,
      bool? enableBackButton,
      Color? bgColor}) {
    return AppBar(
      leading: leading ?? null,
      automaticallyImplyLeading: enableBackButton ?? false,
      backgroundColor: bgColor ?? RmiColors.primaryColor,
      toolbarHeight: toolbarHeight ?? 70,
      elevation: 1,
      title: titleWidget,
    );
  }

  static AppBar rmiAppbarWithBottomBar({
    required Widget titleWidget,
    required PreferredSizeWidget bottom,
    bool? enableBackButton,
    required Widget leading,
  }) {
    return AppBar(
      automaticallyImplyLeading: enableBackButton ?? false,
      backgroundColor: RmiColors.lightBgThemeColor,
      elevation: 1,
      bottom: bottom,
      title: titleWidget,
      leading: leading,
      toolbarHeight: 100,
    );
  }

  static AppBar rmiAppbarWithLogo(
      {bool? enableBackButton, List<Widget>? actionButtons}) {
    return AppBar(
      elevation: 2,
      actions: actionButtons ?? [],
      title: WidgetUtils.assetImage(imagePath: WebpImagePath.logo, height: 30),
      automaticallyImplyLeading: enableBackButton ?? false,
    );
  }

  static RichText fourRichTexts(
      {required String text1,
      required String text2,
      required String text3,
      required String text4,
      TextStyle? text1Style,
      TextStyle? text2Style,
      TextStyle? text3Style,
      TextStyle? text4Style,
      required BuildContext context}) {
    return RichText(
      text: TextSpan(
        children: <TextSpan>[
          TextSpan(
            text: text1,
            style: text1Style ?? Theme.of(context).textTheme.bodyMedium,
          ),
          TextSpan(
            text: text2,
            style: text2Style ?? Theme.of(context).textTheme.titleMedium,
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                ///Commenting this, now we're only focusing for users so no need to show 3 options for now
              },
          ),
          TextSpan(
            text: text3,
            style: text3Style ?? Theme.of(context).textTheme.bodyMedium,
          ),
          TextSpan(
            text: text4,
            style: text4Style ??
                Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: RmiColors.primaryColor),
          ),
        ],
      ),
    );
  }

  static Widget richTwoText(
      {required String text1,
      required String text2,
      TextStyle? text1Style,
      TextStyle? text2Style,
      double? spacing,
      TextAlign? textAlign,
      VoidCallback? onSecondRichPress}) {
    return InkWell(
      onTap: () => onSecondRichPress,
      child: RichText(
        textAlign: textAlign ?? TextAlign.start,
        text: TextSpan(
          style: const TextStyle(fontSize: 24.0, color: Colors.black),
          children: <InlineSpan>[
            TextSpan(text: text1, style: text1Style),
            WidgetSpan(
              child: SizedBox(height: spacing), // vertical spacing
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
            ),
            TextSpan(
              text: text2,
              style: text2Style,
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  ///Commenting this, now we're only focusing for users so no need to show 3 options for now
                  /*WidgetUtils.showBottomSheet(
                      bottomSheetContent: const RegisterAsBottomsheetContent(),
                      isDismissable: true);*/
                  // Get.toNamed(PathName.tnc);
                },
            ),
          ],
        ),
      ),
    );
  }

  static Widget richTwoTextWithTap(
      {required String text1,
      required String text2,
      TextStyle? text1Style,
      TextStyle? text2Style,
      required VoidCallback onSecondRichPress}) {
    return GestureDetector(
      onTap: () => onSecondRichPress,
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 24.0, color: Colors.black),
          children: <TextSpan>[
            TextSpan(text: text1, style: text1Style),
            TextSpan(
              text: text2,
              style: text2Style,
            ),
          ],
        ),
      ),
    );
  }

  static Widget rmiScaffold(
      {Color? bgColor,
      AppBar? appbar,
      required Widget body,
      Widget? drawer,
      bool showBottomNavigationBar = false,
      Widget? bottomNavigationBar,
      Widget? floatingActionButton,
      FloatingActionButtonLocation? fabLocation,
      GlobalKey<ScaffoldState>? key}) {
    return Scaffold(
      drawerEnableOpenDragGesture: false,
      endDrawerEnableOpenDragGesture: false,
      key: key ?? null,
      resizeToAvoidBottomInset: false,
      endDrawer: drawer ?? null,
      backgroundColor: bgColor ?? RmiColors.bgGreyColor,
      appBar: appbar,
      body: body,
      bottomNavigationBar: showBottomNavigationBar ? bottomNavigationBar : null,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: fabLocation,
    );
  }

  static Widget rmiColumn(
      {MainAxisAlignment? mainAxisAlignMent,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> children}) {
    return Column(
        mainAxisAlignment: mainAxisAlignMent ?? MainAxisAlignment.start,
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
        children: children);
  }

  static Row rmiRow(
      {MainAxisAlignment? mainAxisAlignMent,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> children}) {
    return Row(
        mainAxisAlignment: mainAxisAlignMent ?? MainAxisAlignment.start,
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
        children: children);
  }

  static Align blueRmiLogo() {
    return Align(
      child: WidgetUtils.assetImage(
          imagePath: WebpImagePath.logoWhite, height: 55, width: 200),
      alignment: Alignment.center,
    );
  }

  static Container rmiAuthUIBody(
      {required BuildContext context,
      MainAxisAlignment? mainAxisAlignment,
      double? height,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> widgetLists}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context) * 0.9,
      width: Dimensions.screenWidth(context),
      //margin: const EdgeInsets.only(left: 10,right: 10,bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: RmiColors.whiteColor,
      ),
      child: CustomScrollView(slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: WidgetUtils.rmiColumn(
              mainAxisAlignMent: mainAxisAlignment ?? MainAxisAlignment.center,
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: widgetLists),
        ),
      ]),
    );
  }

  static Container digitalSignBodyUI(
      {required BuildContext context,
      MainAxisAlignment? mainAxisAlignment,
      double? height,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> widgetLists}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context),
      width: Dimensions.screenWidth(context),
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: RmiColors.lightBgThemeColor,
      ),
      child: CustomScrollView(slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: WidgetUtils.rmiColumn(
              mainAxisAlignMent: mainAxisAlignment ?? MainAxisAlignment.center,
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: widgetLists),
        ),
      ]),
    );
  }

  static Container documentDetailsBodyUI(
      {required BuildContext context,
      MainAxisAlignment? mainAxisAlignment,
      double? height,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> widgetLists}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context),
      width: Dimensions.screenWidth(context),
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: RmiColors.lightBgThemeColor,
      ),
      child: SingleChildScrollView(
        child: WidgetUtils.rmiColumn(
            mainAxisAlignMent: mainAxisAlignment ?? MainAxisAlignment.center,
            crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
            children: widgetLists),
      ),
    );
  }

  static Container rmiHomeUIBody(
      {required BuildContext context,
      MainAxisAlignment? mainAxisAlignment,
      double? height,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> widgetLists}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context),
      width: Dimensions.screenWidth(context),
      //margin: const EdgeInsets.only(left: 10,right: 10,bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: RmiColors.whiteColor,
      ),
      child: CustomScrollView(slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: WidgetUtils.rmiColumn(
              mainAxisAlignMent: mainAxisAlignment ?? MainAxisAlignment.center,
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: widgetLists),
        ),
      ]),
    );
  }

  static List<BoxShadow> containerShadow() {
    return [
      BoxShadow(
        color: Colors.grey.withOpacity(0.2),
        spreadRadius: 1,
        blurRadius: 2,
        offset: const Offset(1, 1), // changes position of shadow
      ),
    ];
  }

  static Container rmiProfileUIBody(
      {required BuildContext context,
      MainAxisAlignment? mainAxisAlignment,
      double? height,
      double? width,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> widgetLists}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context) * 0.9,
      width: width ?? Dimensions.screenWidth(context),
      //margin: const EdgeInsets.all(30),
      //padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: RmiColors.whiteColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: WidgetUtils.containerShadow(),
      ),
      child: CustomScrollView(slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: WidgetUtils.rmiColumn(
              mainAxisAlignMent: mainAxisAlignment ?? MainAxisAlignment.center,
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: widgetLists),
        ),
      ]),
    );
  }

  static Container orangeHeaderContainer(
      {required BuildContext context, required Widget child, double? height}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context) * 0.27,
      width: Dimensions.screenWidth(context),
      decoration: BoxDecoration(
        color: RmiColors.bgColor.withOpacity(0.9),
        borderRadius: WidgetUtils.bottomLeftAndRightCircularShape(),
      ),
      child: Center(
        child: child,
      ),
    );
  }

  static Widget areYouSureBottomSheet(
      {required String? title,
      String? highlightedText,
      TextStyle? highlightedTextStyle,
      TextStyle? titleTextStyle,
      required BuildContext context,
      required VoidCallback onYesPress}) {
    return Container(
      height: Dimensions.screenHeight(context) * 0.22,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 15),
      decoration: BoxDecoration(
        color: RmiColors.whiteColor,
        borderRadius: WidgetUtils.topLeftAndRightCircularShape(),
      ),
      child: WidgetUtils.rmiColumn(children: [
        WidgetUtils.text(title: title, textStyle: titleTextStyle),
        WidgetUtils.verticalSpacing(10),
        WidgetUtils.text(
            title: '$highlightedText', textStyle: highlightedTextStyle),
        const Spacer(),
        WidgetUtils.rmiRow(
            mainAxisAlignMent: MainAxisAlignment.spaceAround,
            children: [
              WidgetUtils.appButton(
                color: RmiColors.bgColor,
                context: context,
                height: 45,
                //buttonIcon: Icons.edit,
                buttonLabelStyle: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 15, color: RmiColors.whiteColor),
                // enabled: true,
                // isLoading: false,
                onPressed: () {
                  if (Get.isBottomSheetOpen ?? false) {
                    Get.back();
                  }
                },
                buttonLabel: Labels.edit,
              ),
              WidgetUtils.horizontalSpacing(20),
              WidgetUtils.appButton(
                onPressed: onYesPress,
                color: RmiColors.greenColor,
                context: context,
                buttonLabel: Labels.continueLbl.capitalizeFirst.toString(),
                // enabled: true,
                // buttonIcon: Icons.arrow_forward_ios,
                // isLoading: false,
              )
            ]),
      ]),
    );
  }

  static bodyBottomSheetWithTitle(
      {required String? title,
      TextStyle? titleTextStyle,
      required BuildContext context,
      required Widget body,
      double? bottomSheetHeight}) {
    return WidgetUtils.showBottomSheet(
        bottomSheetContent: WidgetUtils.rectangularContainer(
          height: bottomSheetHeight ?? 130,
          width: Dimensions.screenWidth(context),
          color: RmiColors.whiteColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: WidgetUtils.rmiColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignMent: MainAxisAlignment.start,
                children: [
                  WidgetUtils.text(
                      title: title,
                      textStyle: Theme.of(context).textTheme.titleLarge),
                  WidgetUtils.verticalSpacing(15),
                  body
                ]),
          ),
        ),
        elevation: 5,
        isDismissable: true);
  }

  static Widget toggleWidget(
      {required String toggleTitle1,
      required String toggleTitle2,
      required bool toggledSecond,
      required BuildContext context,
      required VoidCallback onToggleTitle1,
      required VoidCallback onToggleTitle2,
      double? width}) {
    return WidgetUtils.rectangularContainer(
        height: 45,
        width: width ?? 170,
        padding: const EdgeInsets.all(5),
        borderRadius: BorderRadius.circular(10),
        color: RmiColors.lightFadeGreen,
        child: WidgetUtils.rmiRow(children: [
          Expanded(
              child: WidgetUtils.buildToggleButton(
                  onPressed: () => !toggledSecond ? () {} : onToggleTitle1(),
                  enable: !toggledSecond,
                  label: toggleTitle1,
                  context: context)),
          Expanded(
              child: WidgetUtils.buildToggleButton(
                  onPressed: () => toggledSecond ? () {} : onToggleTitle2(),
                  enable: toggledSecond,
                  label: toggleTitle2,
                  context: context)),
        ]));
  }

  static Widget toggleWidgetsWithoutNoInitialSelection(
      {required String toggleTitle1,
      required String toggleTitle2,
      required bool enableSecondPartySwitch,
      required bool enableFirstPartySwitch,
      bool? restrictedFirstParty,
      bool? restrictedSecondParty,
      required BuildContext context,
      required VoidCallback onToggleTitle1,
      required VoidCallback onToggleTitle2,
      double? width}) {
    if (kDebugMode) {
      print('***************Insider***************');
      print('enableFirstPartySwitch : ${enableFirstPartySwitch}');
      print('enableSecondPartySwitch : ${enableSecondPartySwitch}');
    }
    return WidgetUtils.rectangularContainer(
        height: 45,
        width: width ?? 170,
        padding: const EdgeInsets.all(5),
        borderRadius: BorderRadius.circular(10),
        color: RmiColors.lightFadeGreen,
        borderColor: RmiColors.borderColor,
        child: WidgetUtils.rmiRow(
            mainAxisAlignMent: MainAxisAlignment.start,
            children: [
              Expanded(
                  child: WidgetUtils.buildToggleButton(
                      onPressed: () => onToggleTitle1(),
                      enable: enableFirstPartySwitch == true &&
                          enableSecondPartySwitch == false,
                      label: toggleTitle1,
                      context: context)),
              WidgetUtils.verticalDivider(context),
              Expanded(
                  child: WidgetUtils.buildToggleButton(
                      onPressed: () => onToggleTitle2(),
                      enable: enableSecondPartySwitch == true &&
                          enableFirstPartySwitch == false,
                      label: toggleTitle2,
                      context: context)),
            ]));
  }

  static Widget buildToggleGroup({
    required List<String> labels,
    required int selectedValue,
    required ValueChanged<int> onValueChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(242, 244, 245, 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          return Container();
        }),
      ),
    );
  }

  static Widget buildToggleButton(
      {required String label,
      required bool enable,
      required VoidCallback onPressed,
      required BuildContext context}) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
          height: 40,
          width: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: enable ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: enable
                    ? RmiColors.blueTextFieldFocusColor
                    : Colors.transparent),
          ),
          child: WidgetUtils.text(
              title: label,
              textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: RmiColors.lightBlackColor1,
                  fontSize: 9,
                  fontWeight: enable ? FontWeight.w600 : FontWeight.w300))),
    );
  }

  static Container dashboardBodyUI(
      {required BuildContext context,
      MainAxisAlignment? mainAxisAlignment,
      double? height,
      CrossAxisAlignment? crossAxisAlignment,
      Color? bgColor,
      Gradient? gradient,
      EdgeInsets? padding,
      required List<Widget> widgetLists,
      bool? isLoading}) {
    return Container(
      height: height ?? Dimensions.screenHeight(context),
      width: Dimensions.screenWidth(context),
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor ?? RmiColors.lightBgThemeColor,
      ),
      child: isLoading == true
          ? Center(
              child: WidgetUtils.showLoadingIndicator(),
            )
          : CustomScrollView(slivers: [
              SliverToBoxAdapter(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                      crossAxisAlignment ?? CrossAxisAlignment.start,
                  children: widgetLists,
                ),
              ),
            ]),
    );
  }

  static rmiPreferredSizeWidget({
    required String title,
    String? subtitle,
    List<Widget>? actions,
    bool centerTitle = true,
    double? widthManage,
    Color? backgroundColor,
    Widget? leading,
    PreferredSizeWidget? bottom,
    double elevation = 4.0,
    bool? automaticallyImplyLeading,
    double? spacing,
    Text? text,
    double? height,
    VoidCallback? onPressedNotification,
    VoidCallback? onPressedMenu,
    TextStyle? textStyle,
    required BuildContext context,
  }) {
    return AppBar(
      titleSpacing: spacing ?? 10,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      toolbarHeight: height,
      bottom: bottom,
      title: text ??
          SizedBox(
            width: Dimensions.screenWidth(context) - (widthManage ?? 0),
            child: Text(
              title,
              textAlign: TextAlign.left,
              style: textStyle ??
                  GoogleFonts.plusJakartaSans(
                    color: RmiColors.darkGreyColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
      titleTextStyle: textStyle,
      actions: actions ??
          [
            WidgetUtils.rmiIconButton(
              icon: SvgPicture.asset(SvgImagePath.hamBurgerIcon),
              height: 15,
              width: 15,
              color: RmiColors.fontBlack,
              onPressed: onPressedMenu ?? () {},
            ),
          ],
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? RmiColors.lightBgThemeColor,
      leading: leading,
      elevation: elevation,
    );
  }

  static SizedBox verticalSpacer(double? spacing) {
    return SizedBox(height: spacing ?? 10);
  }

  static SizedBox horizontalSpacer(double? spacing) {
    return SizedBox(width: spacing ?? 10);
  }

  static RichText rmiRichfourText({
    required String prefixText,
    required String highlightedText,
    required Color highlightedColor,
    required String suffixText,
    String? actionText,
    required Color actionColor,
    TextSpan? childrens,
    double fontSize = 10,
    double actionFontSize = 10,
    double highlightedTextFontSize = 10,
    double suffixFontSize = 10,
    TextStyle? textstyle,
    TextStyle? hightlightertextstyle,
  }) {
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: fontSize, color: RmiColors.fontDarkGrey),
        children: [
          TextSpan(
              text: prefixText,
              style: textstyle ??
                  TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: suffixFontSize,
                  )),
          TextSpan(
            text: highlightedText,
            style: hightlightertextstyle ??
                TextStyle(
                  fontWeight: FontWeight.w700,
                  color: highlightedColor,
                  fontSize: highlightedTextFontSize,
                ),
          ),
          TextSpan(
              text: '$suffixText\n',
              style: textstyle ??
                  TextStyle(
                    color: RmiColors.fontDarkGrey,
                    fontWeight: FontWeight.w400,
                    fontSize: suffixFontSize,
                  )),
          TextSpan(
            text: actionText,
            style: textstyle ??
                TextStyle(
                  fontWeight: FontWeight.w700,
                  color: actionColor,
                  fontSize: actionFontSize,
                ),
          ),
        ],
      ),
    );
  }

  static RichText rmiRichthreeText({
    required String text1,
    required String text2,
    required String text3,
    TextSpan? childrens,
    double fontSize = 10,
    double actionFontSize = 10,
    double highlightedTextFontSize = 10,
    double suffixFontSize = 10,
    FontWeight? prefixFontWeight,
    FontWeight? suffixFontWeight,
    FontWeight? highlightedTextfontWeight,
  }) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
            fontSize: fontSize,
            color: RmiColors.fontDarkGrey,
            fontWeight: FontWeight.w700),
        children: [
          TextSpan(
              text: text1,
              style: TextStyle(
                fontWeight: prefixFontWeight ?? FontWeight.w700,
                fontSize: suffixFontSize,
              )),
          TextSpan(
            text: '\n$text2',
            style: TextStyle(
              fontWeight: highlightedTextfontWeight ?? FontWeight.w700,
              fontSize: highlightedTextFontSize,
            ),
          ),
          TextSpan(
              text: '\n$text3',
              style: TextStyle(
                color: RmiColors.fontDarkGrey,
                fontWeight: suffixFontWeight ?? FontWeight.w700,
                fontSize: suffixFontSize,
              )),
        ],
      ),
    );
  }

  static Widget rmiIconButton(
      {double? height,
      double? width,
      required Widget icon,
      Color? color,
      required VoidCallback onPressed}) {
    return IconButton(
      icon: icon,
      color: color,
      onPressed: onPressed,
    );
  }

  static SizedBox customElevatedButton(
      {double? height,
      double? width,
      String? text,
      required VoidCallback onPressed,
      Color? color,
      Color? textColor,
      TextStyle? textStyle,
      EdgeInsetsGeometry? padding,
      Widget? child,
      BorderRadius? borderRadius,
      Alignment? alignment,
      required bool isEnabled,
      required BuildContext context}) {
    return SizedBox(
      height: height ?? 45.0,
      width: width ?? Dimensions.screenWidth(context) - 45,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          alignment: alignment ?? Alignment.center,
          backgroundColor:
              isEnabled == true ? color : RmiColors.buttonDisabledColor,
          padding: padding ??
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(10.0),
          ),
        ),
        child: child ??
            WidgetUtils.text(
                title: text,
                textStyle: TextStyle(
                    color: isEnabled == true ? textColor : Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
      ),
    );
  }

  static Widget rmiAnimatedContainer(
      {BuildContext? context,
      // required bool isVisible,
      required Widget child,
      duration = const Duration(milliseconds: 300),
      EdgeInsets? padding,
      Color? color,
      EdgeInsetsGeometry? margin,
      borderRadius = 5.0,
      Decoration? decoration}) {
    return AnimatedContainer(
      duration: duration,
      padding: padding ?? const EdgeInsets.all(10),
      margin: margin,
      width: double.infinity,
      decoration: decoration ??
          BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: color ?? RmiColors.backgroundWhite,
          ),
      child: child,
    );
  }

  static Widget rmiDropDown1({
    required String value,
    // required String errorMessage,
    // required bool error,
    required ValueChanged<String?> onDropDownChanged,
    required List<String> items,
    required BuildContext context,
    Widget? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                color: RmiColors.dropdownBorder,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: DropdownButton<String>(
              icon: SvgPicture.asset(SvgImagePath.dropdown_arrow),
              focusColor: Colors.transparent,
              isExpanded: true,
              underline: const SizedBox(),
              hint: hint ??
                  WidgetUtils.text(
                      title: 'ID PROOF*',
                      maxLines: 1,
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: RmiFontSize.fontSizeXS)),
              value: (value.isNotEmpty && StaticData.proofs.contains(value) ||
                      StaticData.party.contains(value))
                  ? value
                  : null,
              items: items.map((proof) {
                return DropdownMenuItem<String>(
                  value: proof,
                  child: WidgetUtils.text(
                      title: proof,
                      maxLines: 1,
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: RmiFontSize.fontSizeS)),
                );
              }).toList(),
              onChanged: onDropDownChanged,
            )),
        const SizedBox(width: 10),
        // if (error)
        //   Padding(
        //     padding: const EdgeInsets.only(top: 5),
        //     child: WidgetUtils.text(
        //       color: Colors.red,
        //       text: errorMessage,
        //       fontSize: 12,
        //     ),
        //   )
        // else
        //   const SizedBox.shrink(),
      ],
    );
  }

  static Widget rmiContainer(
      {required Widget child,
      EdgeInsets? padding,
      BoxDecoration? decoration,
      EdgeInsets? margin,
      double? height,
      double? width,
      Color? color,
      Alignment? alignment}) {
    return Container(
      padding: padding ?? const EdgeInsets.all(5),
      margin: margin,
      height: height,
      width: width,
      decoration: decoration ??
          BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: color ?? RmiColors.backgroundWhite),
      alignment: alignment ?? AlignmentDirectional.centerStart,
      child: child,
    );
  }

  static Widget buildToggleSection({
    required CustomToggleController controller,
    required List<String> labels,
    required ValueChanged<int> onValueChanged,
    required BuildContext context,
    double? height,
    double? width,
    EdgeInsets? padding,
    Decoration? decoration,
  }) {
    return Container(
      width: width ?? MediaQuery.of(context).size.width * 0.37,
      padding: padding ?? EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: decoration ??
          BoxDecoration(
            color: Color.fromRGBO(242, 244, 245, 1),
            borderRadius: BorderRadius.circular(6),
          ),
      child: rmiToggleButton(
        labels: labels,
        controller: controller,
        onValueChanged: onValueChanged,
        context: context,
      ),
    );
  }

  static Widget rmiToggleButton({
    required labels,
    required CustomToggleController controller,
    required ValueChanged<int> onValueChanged,
    required BuildContext context,
  }) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(
          labels.length,
          (index) => GestureDetector(
            onTap: () {
              controller.updateSelectedValue(index);
              onValueChanged(index);
            },
            child: Container(
              alignment: Alignment.center,
              height: Dimensions.screenHeight(context) / 35,
              width: Dimensions.screenWidth(context) / 6,
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: controller.selectedValue.value == index
                    ? Colors.white
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: controller.selectedValue.value == index
                      ? RmiColors.textfieldBorderColor
                      : Colors.transparent,
                ),
              ),
              child: WidgetUtils.text(
                  title: labels[index],
                  textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: controller.selectedValue.value == index
                            ? Color(0xFF4E4D4D)
                            : Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      )),
            ),
          ),
        ),
      ),
    );
  }

  static Text textRich({
    required BuildContext context,
    required List<TextSpan> children,
  }) {
    return Text.rich(
      TextSpan(
        children: children,
      ),
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
    );
  }

  static Widget customBottomNavigationBar({
    required List<String?> svgAssets, // Changed to nullable strings
    required List<String> labels,
    required int currentIndex,
    required Function(int) onTap,
    List<String?>? activeSvgAssets, // Changed to nullable strings
    required Color selectedItemColor,
    required Color unselectedItemColor,
    required Color unselectedTextColor,
    required BuildContext context,
    Color? bottomBarBgColor,
    double iconSize = 24.0,
    double selectedFontSize = 12.0,
    double unselectedFontSize = 10.0,
    double elevation = 0.0,
    Color backgroundColor = Colors.white,
    bool showSelectedLabels = true,
    bool showUnselectedLabels = true,
    double? itemPadding,
    Duration animationDuration = const Duration(milliseconds: 300),
    Curve animationCurve = Curves.easeInOut,
    double? height,
    double? tileRadius,
    double? tilePadding,
    Color tileBgColor = Colors.white,
  }) {
    assert(svgAssets.length == labels.length);
    if (activeSvgAssets != null) {
      assert(activeSvgAssets.length == svgAssets.length);
    }

    final double barHeight = height ?? kBottomNavigationBarHeight;

    return SizedBox(
      height: barHeight,
      child: Row(
        children: List.generate(svgAssets.length, (index) {
          final bool isSelected = index == currentIndex;
          final Color itemColor =
              isSelected ? selectedItemColor : unselectedItemColor;
          final double fontSize =
              isSelected ? selectedFontSize : unselectedFontSize;
          final bool showLabel =
              isSelected ? showSelectedLabels : showUnselectedLabels;
          final String? svgAsset = isSelected && activeSvgAssets != null
              ? activeSvgAssets[index]
              : svgAssets[index];

          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration: animationDuration,
                curve: animationCurve,
                color: bottomBarBgColor,
                padding: EdgeInsets.all(itemPadding ?? 3.0),
                child: WidgetUtils.rmiColumn(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignMent: MainAxisAlignment.center,
                  children: [
                    if (isSelected)
                      WidgetUtils.rmiContainer(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        padding: EdgeInsets.all(tilePadding ?? 10),
                        decoration: BoxDecoration(
                          color: tileBgColor,
                          borderRadius: BorderRadius.circular(tileRadius ?? 13),
                        ),
                        child: WidgetUtils.rmiColumn(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignMent: MainAxisAlignment.center,
                          children: [
                            if (svgAsset != null) // Only show icon if available
                              SvgPicture.asset(
                                svgAsset,
                                height: iconSize,
                                width: iconSize,
                                colorFilter: ColorFilter.mode(
                                  itemColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            if (showLabel)
                              WidgetUtils.text(
                                title: labels[index],
                                textStyle: TextStyle(
                                  color: RmiColors.fontDarkGrey,
                                  fontSize: fontSize,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.normal,
                                ),
                              ),
                          ],
                        ),
                      )
                    else
                      WidgetUtils.rmiColumn(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignMent: MainAxisAlignment.center,
                        children: [
                          if (svgAsset != null)
                            SvgPicture.asset(
                              svgAsset,
                              height: iconSize,
                              width: iconSize,
                              colorFilter: ColorFilter.mode(
                                itemColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          if (showLabel)
                            WidgetUtils.text(
                              title: labels[index],
                              textStyle: TextStyle(
                                color: unselectedTextColor.withOpacity(0.42),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                        ],
                      )
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  static Widget rmiCMSLogoWithText({
    required BuildContext context,
  }) {
    return WidgetUtils.rmiRow(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignMent: MainAxisAlignment.center,
        children: [
          WidgetUtils.text(
              title: 'Powered by',
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.fontDarkGrey,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  fontFamily: AppFontFamily.plusJakartaSans)),
          WidgetUtils.horizontalSpacing(5),
          WidgetUtils.rmiContainer(
              color: RmiColors.transparent,
              height: 35,
              width: 70,
              child: WidgetUtils.svgAssetImage(
                imagePath: SvgImagePath.cmsLogo2,
              ))
        ]);
  }
}
