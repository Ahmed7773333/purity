import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_constants.dart';
import 'package:purity/core/utilities/app_themes.dart';

class VerifyCodeTextField extends StatefulWidget {
  const VerifyCodeTextField({
    Key? key,
    this.controller,
    this.keyboardType,
    this.hintText,
    this.onChanged,
  }) : super(key: key);
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;

  @override
  State<VerifyCodeTextField> createState() => _VerifyCodeTextFieldState();
}

class _VerifyCodeTextFieldState extends State<VerifyCodeTextField> {
  bool isVisibile = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true,
      controller: widget.controller,
      style: AppThemes.textStyle_1(26, letterSpacing: 5),
      keyboardType: widget.keyboardType,
      textDirection: AppThemes.textDirection,
      textAlign: TextAlign.center,
      textAlignVertical: TextAlignVertical.bottom,
      onChanged: widget.onChanged,
      cursorColor: AppColors.primaryColor,
      maxLength: 6,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      // showCursor: false,
      decoration: InputDecoration(
        contentPadding: AppConstants.textFormPadding_2,
        hintText: widget.hintText,
        counterText: '',
        hintStyle: AppThemes.hintTextStyle_4,
        hintTextDirection: AppThemes.textDirection,
        border: AppThemes.roundedTextFormBorder(),
        enabledBorder: AppThemes.roundedTextFormBorder(),
        focusedBorder: AppThemes.roundedTextFormBorder(),
      ),
    );
  }
}
