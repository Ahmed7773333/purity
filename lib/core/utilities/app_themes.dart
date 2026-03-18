import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';

class AppThemes {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: const Color(0xfff4f4f4),
      useMaterial3: true,
      primarySwatch: const MaterialColor(0xFF0F3057, {
        50: Color(0xFFE6EEF8),
        100: Color(0xFFC0D3E5),
        200: Color(0xFF96B7D2),
        300: Color(0xFF6B9BC0),
        400: Color(0xFF4681AF),
        500: Color(0xFF0F3057), // Set the primary color
        600: Color(0xFF0D2850),
        700: Color(0xFF0B2149),
        800: Color(0xFF091A42),
        900: Color(0xFF07133B),
      }),
      primaryColor: AppColors.yellowColor,
      fontFamily: 'Cairo',
      // textTheme: TextTheme(),
    );
  }

  static TextStyle textStyle_1(double fontSize, {double? letterSpacing}) {
    return TextStyle(
      color: AppColors.mainFontColor,
      letterSpacing: letterSpacing,
      fontSize: fontSize,
    );
  }

  static TextStyle textStyle_2(double fontSize) {
    return TextStyle(
      color: AppColors.mainFontColor,
      fontWeight: FontWeight.bold,
      fontSize: fontSize,
    );
  }

  static TextStyle textStyle_3(double fontSize) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: fontSize,
    );
  }

  static TextStyle textStyle_4(double fontSize) {
    return TextStyle(
      color: AppColors.primaryColor,
      fontWeight: FontWeight.bold,
      fontSize: fontSize,
    );
  }

  static const TextStyle textStyle_5 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );
  static const TextStyle textStyle_6 = TextStyle(
    color: AppColors.primaryColor,
    fontWeight: FontWeight.bold,
    fontSize: 12,
  );
  static const TextStyle textStyle_7 = TextStyle(
    color: AppColors.primaryColor,
    fontSize: 15,
  );
  static const TextStyle textStyle_8 = TextStyle(
    color: AppColors.descFontColor,
    fontSize: 9,
  );
  static const TextStyle textStyle_9 = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );
  static const TextStyle textStyle_10 = TextStyle(
    color: Colors.white,
    fontSize: 16,
  );
  static const TextStyle textStyle_11 = TextStyle(
    color: AppColors.mainFontColor,
    fontSize: 27,
  );
  static const TextStyle textStyle_12 = TextStyle(
    color: AppColors.primaryColor,
    fontSize: 20,
  );
  static const TextStyle textStyle_13 = TextStyle(
    color: Colors.white,
    fontSize: 12,
  );
  static const TextStyle textStyle_14 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.primaryColor,
    fontSize: 11,
  );
  static const TextStyle textStyle_15 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.yellowColor,
    fontSize: 15,
  );
  static const TextStyle textStyle_16 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.mainFontColor,
    fontSize: 15,
  );
  static const TextStyle textStyle_17 = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 10,
  );
  static const TextStyle textStyle_18 = TextStyle(
    color: AppColors.mainFontColor,
    fontWeight: FontWeight.bold,
    fontSize: 22,
  );
  static const TextStyle textStyle_19 = TextStyle(
    color: AppColors.primaryColor,
    fontSize: 24,
  );
  static const TextStyle textStyle_20 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.pointColor,
    fontSize: 18,
  );
  static const TextStyle textStyle_21 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.greenColor,
    fontSize: 14,
  );
  static const TextStyle textStyle_22 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.primaryColor,
    fontSize: 14,
  );
  static const TextStyle textStyle_23 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.primaryColor,
    fontSize: 18,
  );
  static const TextStyle textStyle_24 = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 13,
  );
  static const TextStyle textStyle_25 = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.greenColor,
    fontSize: 16,
  );
  static TextStyle hintTextStyle_1 = TextStyle(
    color: AppColors.mainFontColor.withOpacity(0.5),
    fontSize: 21,
  );
  static TextStyle hintTextStyle_4 = TextStyle(
    color: AppColors.mainFontColor.withOpacity(0.5),
    letterSpacing: 7,
    fontSize: 26,
  );
  static const TextStyle errorTextStyle_1 = TextStyle(
    color: AppColors.errorColor,
    fontWeight: FontWeight.w600,
    fontSize: 8,
  );

  static OutlineInputBorder primaryTextFormBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    gapPadding: 10,
    borderSide: const BorderSide(
      color: AppColors.bordrColor,
      width: 0.5,
    ),
  );
  static OutlineInputBorder primaryTextFormErrorBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    gapPadding: 10,
    borderSide: const BorderSide(
      color: AppColors.errorColor,
      width: 0.5,
    ),
  );
  static OutlineInputBorder roundedTextFormBorder(
          {Color? color, bool isError = false}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        gapPadding: 10,
        borderSide: BorderSide(
          color: isError
              ? AppColors.errorColor
              : color ?? AppColors.roundedBordrColor,
          width: 1,
        ),
      );
  static OutlineInputBorder searchTextFormBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(
      color: AppColors.roundedBordrColor,
      width: 1,
    ),
  );

  static TextDirection textDirection = TextDirection.ltr;
  static TextAlign textAlign = TextAlign.right;
}
