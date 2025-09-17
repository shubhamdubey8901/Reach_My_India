import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';

/// all custom application theme
class AppTheme {
  /// default application theme
  static ThemeData get basic => ThemeData(
      useMaterial3: true,
      scrollbarTheme: const ScrollbarThemeData().copyWith(
        interactive: true,
        thumbColor: WidgetStateProperty.all(RmiColors.primaryColor),
        thickness: WidgetStateProperty.all(5),
        trackColor: WidgetStateProperty.all(RmiColors.greyColor),
      ),
      iconButtonTheme: IconButtonThemeData(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all<Color>(RmiColors.transparent),
            foregroundColor: WidgetStateProperty.all<Color>(RmiColors.primaryColor),
            //overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
            padding: WidgetStateProperty.all<EdgeInsets>(const EdgeInsets.all(10)),
          )),
      primarySwatch: RmiColors.primaryColor,
      canvasColor: RmiColors.whiteColor,
      primaryColor: RmiColors.primaryColor,
      brightness: Brightness.light,
      highlightColor: RmiColors.whiteColor,
      scaffoldBackgroundColor: RmiColors.whiteColor,
      datePickerTheme: DatePickerThemeData(
        surfaceTintColor: RmiColors.whiteColor,
        headerForegroundColor: RmiColors.whiteColor,
        headerHeadlineStyle: TextStyle(
            fontSize: RmiFontSize.titleLarge, color: RmiColors.whiteColor),
        dayStyle: GoogleFonts.poppins(
            fontSize: RmiFontSize.bodySmall, color: RmiColors.primaryColor),
        weekdayStyle: GoogleFonts.poppins(
            fontSize: RmiFontSize.bodySmall, color: RmiColors.primaryColor),
        backgroundColor: RmiColors.whiteColor,
        headerBackgroundColor: RmiColors.primaryColor,
      ),
      textTheme: AppTextTheme.plusJakartaTheme());
}




class AppTextTheme {
  static TextTheme googleTheme() {
    return TextTheme(
        headlineLarge:  GoogleFonts.poppins(
            fontSize: RmiFontSize.headlineLarge,
            fontWeight: FontWeight.w400,
            color: RmiColors.bgColor),
        /*GoogleFonts.poppins(
                  fontSize: RmiFontSize.headlineLarge,
                  fontWeight: FontWeight.w400,
                  color: RmiColors.bgColor),*/
        headlineMedium: GoogleFonts.poppins(
            fontSize: RmiFontSize.headlineMedium,
            fontWeight: FontWeight.w600,
            color: RmiColors.blackColor),
        headlineSmall: GoogleFonts.poppins(
            fontSize: RmiFontSize.headlineSmall,
            fontWeight: FontWeight.w600,
            color: RmiColors.blackColor),
        bodyLarge: GoogleFonts.poppins(
            fontSize: RmiFontSize.bodyLarge,
            color: RmiColors.lightBlackColor),
        titleSmall: GoogleFonts.poppins(
            fontSize: RmiFontSize.titleSmall,
            color: RmiColors.lightBlackColor),
        titleMedium: GoogleFonts.poppins(
            fontSize: RmiFontSize.titleMedium,
            color: RmiColors.blackColor,
            fontWeight: FontWeight.w600),
        bodyMedium: GoogleFonts.poppins(
            fontSize: RmiFontSize.bodyMedium,
            color: RmiColors.lightBlackColor,
            fontWeight: FontWeight.w400),
        displayLarge: GoogleFonts.poppins(
            fontSize: RmiFontSize.displayLarge,
            color: RmiColors.lightSkyColor,
            fontWeight: FontWeight.w800));
  }

  static TextTheme plusJakartaTheme() {
    return TextTheme(
        labelLarge: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.labelLarge,
            fontWeight: FontWeight.w500,
            color: RmiColors.primaryColor),
        headlineLarge: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.headlineLarge,
            fontWeight: FontWeight.w700,
            color: RmiColors.bgColor),
        headlineMedium: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.headlineMedium,
            fontWeight: FontWeight.w600,
            color: RmiColors.blackColor),
        headlineSmall: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.headlineSmall,
            fontWeight: FontWeight.w600,
            color: RmiColors.blackColor),
        bodyLarge: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.bodyLarge,
            color: RmiColors.lightBlackColor),
        titleSmall: TextStyle(
            fontSize: RmiFontSize.titleSmall,
            fontWeight: FontWeight.w700,
            fontFamily: AppFontFamily.plusJakartaSans,
            color: RmiColors.lightBlackColor),
        titleMedium: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.titleMedium,
            color: RmiColors.blackColor,
            fontWeight: FontWeight.w700),
        titleLarge: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.titleLarge,
            color: RmiColors.blackColor,
            fontWeight: FontWeight.w700),
        bodyMedium: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.bodyMedium,
            color: RmiColors.lightBlackColor,
            fontWeight: FontWeight.w400),
        displayLarge: TextStyle(
            fontFamily: AppFontFamily.plusJakartaSans,
            fontSize: RmiFontSize.displayLarge,
            color: RmiColors.lightSkyColor,
            fontWeight: FontWeight.w800));
  }
}
