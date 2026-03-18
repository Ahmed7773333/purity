import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    Key? key,
    required this.text,
    this.color = AppColors.primaryColor,
    this.onPressed,
    this.style,
  }) : super(key: key);
  final String text;
  final Color color;
  final void Function()? onPressed;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 200,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          elevation: MaterialStateProperty.all<double>(4),
          shadowColor: MaterialStateProperty.all<Color>(AppColors.darkColor),
          backgroundColor: MaterialStateProperty.all<Color>(color),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: color),
            ),
          ),
        ),
        child: FittedBox(
          child: Text(
            text,
            style: style ??
                AppThemes.textStyle_1(16)
                    .copyWith(color: Colors.white, letterSpacing: 1),
          ),
        ),
      ),
    );
  }
}
