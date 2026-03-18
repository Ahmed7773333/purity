import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';

Future<DateTime?> showDatepicker(BuildContext context) async {
  return showDatePicker(
    context: context,
    initialDate: DateTime.now().weekday == 1 ||
            DateTime.now().weekday == 3 ||
            DateTime.now().weekday == 6
        ? DateTime.now()
        : DateTime.now()
            .add(Duration(days: DateTime.now().weekday == 4 ? 2 : 1)),
    firstDate: DateTime(2023, 1),
    lastDate: DateTime.now().add(const Duration(days: 60)),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary:
                AppColors.primaryColor, // selected day circle color, text color
            onPrimary: Colors.white, // text inside selected day circle
            onSurface: Colors.black, // default text color
            surface: Colors.white, // background color
          ),
          datePickerTheme: const DatePickerThemeData(
            headerBackgroundColor: AppColors.primaryColor,
            headerForegroundColor: Colors.white,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryColor, // button text color
            ),
          ),
        ),
        child: child!,
      );
    },
    selectableDayPredicate: (day) {
      return day.weekday == 1 || day.weekday == 3 || day.weekday == 6
          ? true
          : false;
    },
    keyboardType: TextInputType.text,
  );
}
