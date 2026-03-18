import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';

class LabelChip extends StatelessWidget {
  final String label;

  const LabelChip({
    Key? key,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffb9f8d3),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(label,
          style: AppThemes.textStyle_16
              .copyWith(color: const Color(0xff30b368), fontSize: 18)),
    );
  }
}
