import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';

class RememberMeCheckBox extends StatefulWidget {
  const RememberMeCheckBox({
    Key? key,
  }) : super(key: key);
  @override
  State<RememberMeCheckBox> createState() => _RememberMeCheckBoxState();
}

class _RememberMeCheckBoxState extends State<RememberMeCheckBox> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: LocalData.data.isChecked,
          onChanged: (value) {
            setState(() {
              LocalData.data.isChecked = value!;
            });
          },
        ),
        InkWell(
          onTap: () {
            setState(() {
              LocalData.data.isChecked = !LocalData.data.isChecked;
            });
          },
          child: Text(
            AppStrings.rememberMe,
            style: AppThemes.textStyle_1(16).copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
