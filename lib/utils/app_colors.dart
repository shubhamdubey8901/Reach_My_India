import 'package:flutter/material.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';

class RmiColors {
  // static MaterialColor primaryColor =
  //     buildMaterialColor(const Color(0xff3d4094));
  //
  // static MaterialColor primaryColor =
  //     buildMaterialColor(const Color(0xff3700b3));
  static MaterialColor primaryColor =
      buildMaterialColor(const Color(0xff033923));

  //static const Color orangeColor = Color(0xffFD9833);
  //static const Color bgColor = Color(0xff3700b3);
  static const Color bgColor = Color(0xff033923);
  static const Color lightBlackColor = Color(0xff404040);
  static const Color lightBlackColor1 = Color(0xff0B0712);
  static Color bgGreyColor = const Color(0xffF8F8F8);
  static Color greyColor = const Color(0xffA9A8AD);
  static Color lightGreyColor = const Color(0xffF2F2F2);
  static const Color textBlueColor1 = Color(0xff136EF8);
  static Color textBlueColor = primaryColor;

  // static const Color stepperActiveColor = Color(0xff39A1FF);
  static Color stepperActiveColor = primaryColor;
  static const Color stepperInActiveColor = Color(0xffE6E6E7);
  static Color borderColor = blueTextFieldFocusColor;
  static const Color indigoColor = Color(0xff6610f2);
  static const Color serviceTileBorderColor = Color(0xffCCC6E1);

  //static Color blueTextFieldFocusColor = const Color(0xff8DBCD3);
  static const Color blueTextFieldFocusColor = Color(0xff8DBCD3);
  static Color lightFadeGreen = const Color(0xffF2F4F5);
  static const Color lightSkyColor = Color(0xff49bce0);
  static const Color lightOrangeColor = Color(0xfff66547);
  static const Color pinkColor = Color(0xffec4c66);
  static const Color textFieldTextColor = Color(0xff404040);

  //static const Color errorTextColor = Color(0xffff0000);
  static Color errorTextColor = primaryColor;

  //static const Color cursorColor = Color(0xff3d4094);
  static Color cursorColor = primaryColor;
  static const Color blackColor = Color(0xff4E4D4D);
  static const Color blackTextColor = Color(0xff000000);
  static const Color blueTextColor = Color(0xff00008b);
  static const Color greenColor = Color(0xff1F983A);
  static const Color buttonColor = Color(0xff048551);
  static const Color lightBgThemeColor = Color(0xffF0EEFF);
  static const Color lightNewBgThemeColor = Color(0xffCFE7FA);
  static const Color selectedTabColor = Color(0xff39A1FF);
  static const Color darkGreyColor = Color(0xff49454F);
  static const Color redColor = Color(0xffD32F2F);
  static const Color whiteColor = Colors.white;
  static const Color transparent = Colors.transparent;
  static const Color lightNewAppBarColor = Color(0xffCFE7FA);

  //Shubham
  static const backgroundWhite = Color(0xFFFFFFFF);
  static const backgroundColor = Color(0xFFF0EEFF);
  static const backgroundYellow = Color.fromRGBO(255, 254, 209, 1);
  static const fontGrey = Color.fromRGBO(78, 77, 77, 1);
  static const fontDarkGrey = Color(0xFF4E4D4D);
  static const fontLightGrey = Color.fromRGBO(78, 77, 77, 0.8);
  static const checkMark = Colors.green;
  static const fontBlack = Colors.black;
  static const appBarColor = Color.fromRGBO(240, 238, 255, 1);
  static const dropdownBorder = Color.fromRGBO(141, 188, 211, 1);
  static const toggleBorder = Color(0xFF8DBCD3);
  static const labelIsNewColor = Color(0xFF3700B3);
  static const labelIsPendingColor = Color(0xFFEABD2B);
  static const backgroundTransparent = Color(0xFFD2D0DF);
  static const avatarColor1 = Color(0xFFE7F3FF);
  static const avatarColor2 = Color(0xFFF8FDC5);
  static const avatarColor3 = Color(0xFFF5FEE6);
  static const textfieldBorderColor = Color(0xFF8DBCD3);
  static const buttonDisabledColor = Color(0xFFE4E3E4);
  static const dividerColor = Color(0xFF6B6B6B);
  static const linkColor = Color(0xFF375DFB);
  static const highlighter = Color(0xFF312F2F);
  static const unSelectedItemColor = Color(0xFFADA3FC);
  static const selectedItemColor = Color(0xFF2C2A63);
  static const dotPointerColor = Color(0xFFD9D9D9);
  static const highlightingTextColor = Color(0xFF3B3AA7);
  static const lightGray = Color(0xff6D6B6B);
  static const webLinkColor = Color(0xff39A1FF);
  static const statusPendingColor = Color(0xffF5CC14);
  static const statusProcessingColor = Color(0xffF25656);
  static const statusSuccessColor = Color(0xff47C35A);
  static const addIconColor = Color(0xffD2D2D2);
  static const containerBorderColor = Color(0xffD7D7D7);
  static const darkFontColor = Color(0xff565454);
  static const Color cardBackGroundColor = Color(0xffF2F2F2);
  static const Color cardTextColor = Color(0xffB4362A);
  static const Color buttonTextColor = Color(0xff0D6E98);
  static const Color bannerBorderColor = Color(0xff008F41);
  static const Color bannerTextYellowColor = Color(0xffFFF293);
  static const Color buttonBorderColor = Color(0xff008F41);
  static const Color newFontLightGreyColor = Color(0xff686868);
  static const Color greenBGColor = Color(0xff006838);
}

MaterialColor buildMaterialColor(Color color) {
  List strengths = <double>[.05];
  Map<int, Color> swatch = {};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }
  strengths.forEach((strength) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((ds < 0 ? r : (255 - r)) * ds).round(),
      g + ((ds < 0 ? g : (255 - g)) * ds).round(),
      b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      1,
    );
  });
  print(MaterialColor(color.value, swatch));
  return MaterialColor(color.value, swatch);
}

class RmiTextStyles {
  static floatingLabelTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.headlineMedium?.copyWith(
        color: RmiColors.fontDarkGrey,
        fontWeight: FontWeight.w600,
        fontSize: 14);
  }

  static separateLabelStyle(BuildContext context) {
    return Theme.of(context).textTheme.headlineMedium?.copyWith(
        color: RmiColors.fontDarkGrey,
        fontWeight: FontWeight.w600,
        fontSize: 12);
  }

  static smallTextStyle(BuildContext context) {
    return Theme.of(context)
        .textTheme
        .titleSmall
        ?.copyWith(fontSize: 13, fontWeight: FontWeight.w600);
  }
  static semiBoldTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.headlineMedium?.copyWith(
      fontSize: Dimensions.screenHeight(context) < 600 ?  9  : 12,
      color: RmiColors.fontDarkGrey,
      fontWeight: FontWeight.w600,
    );
  }
  static semiBoldTextStyleWithWhiteColor(BuildContext context) {
    return Theme.of(context).textTheme.headlineMedium?.copyWith(
      fontSize: Dimensions.screenHeight(context) < 600 ?  9  : 12,
      color: RmiColors.whiteColor,
      fontWeight: FontWeight.w600,
    );
  }
}
