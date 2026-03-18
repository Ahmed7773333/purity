import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';

class SecondTextField extends StatefulWidget {
  const SecondTextField({
    Key? key,
    this.hintText,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.suffixIcon,
    this.inputFormatters,
  }) : super(key: key);
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool readOnly;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<SecondTextField> createState() => _SecondTextFieldState();
}

class _SecondTextFieldState extends State<SecondTextField> {
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(20),
      child: TextFormField(
        controller: widget.controller,
        style: AppThemes.textStyle_1(18),
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        inputFormatters: widget.inputFormatters,
        textDirection: AppThemes.textDirection,
        textAlign: AppThemes.textAlign,
        cursorHeight: 25,
        cursorColor: AppColors.primaryColor,
        onChanged: widget.onChanged,
        onTap: widget.onTap,
        readOnly: widget.readOnly,
        decoration: InputDecoration(
          fillColor: Colors.white,
          hintText: widget.hintText,
          hintStyle: AppThemes.hintTextStyle_1,
          hintTextDirection: AppThemes.textDirection,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          suffixIcon: widget.suffixIcon,
          border: AppThemes.roundedTextFormBorder(color: Colors.white),
          enabledBorder: AppThemes.roundedTextFormBorder(color: Colors.white),
          focusedBorder: AppThemes.roundedTextFormBorder(color: Colors.white),
          errorBorder: AppThemes.roundedTextFormBorder(isError: true),
          focusedErrorBorder: AppThemes.roundedTextFormBorder(isError: true),
        ),
      ),
    );
  }
}
