import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_constants.dart';
import 'package:purity/core/utilities/app_themes.dart';

class PrimaryTextField extends StatefulWidget {
  const PrimaryTextField({
    Key? key,
    this.hintText,
    this.labelText,
    this.controller,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.onChanged,
    this.onTap,
    this.inputFormatters,
  }) : super(key: key);
  final String? hintText;
  final String? labelText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  @override
  State<PrimaryTextField> createState() => _PrimaryTextFieldState();
}

class _PrimaryTextFieldState extends State<PrimaryTextField> {
  bool isVisibile = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      style: AppThemes.textStyle_1(16),
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      inputFormatters: widget.inputFormatters,
      obscureText: widget.obscureText && !isVisibile,
      textDirection: AppThemes.textDirection,
      textAlign: AppThemes.textAlign,
      textAlignVertical: TextAlignVertical.bottom,
      cursorHeight: 25,
      cursorColor: AppColors.primaryColor,
      onChanged: widget.onChanged,
      onTap: widget.onTap,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: AppConstants.textFormPadding_1,
        suffixIcon: widget.obscureText
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isVisibile = !isVisibile;
                  });
                },
                padding: const EdgeInsets.only(left: 20),
                iconSize: 30,
                icon: Icon(
                  isVisibile
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color:
                      isVisibile ? AppColors.darkColor : AppColors.primaryColor,
                ),
              )
            : null,
        hintText: widget.hintText,
        hintStyle: AppThemes.hintTextStyle_1,
        hintTextDirection: AppThemes.textDirection,
        labelStyle: AppThemes.textStyle_1(18),
        labelText: widget.labelText ?? widget.hintText,
        border: AppThemes.primaryTextFormBorder,
        enabledBorder: AppThemes.primaryTextFormBorder,
        focusedBorder: AppThemes.primaryTextFormBorder,
        errorBorder: AppThemes.primaryTextFormErrorBorder,
        errorStyle: AppThemes.errorTextStyle_1,
        focusedErrorBorder: AppThemes.primaryTextFormErrorBorder,
      ),
    );
  }
}
