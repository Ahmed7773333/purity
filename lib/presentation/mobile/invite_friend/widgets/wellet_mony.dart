import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';

class WelletMony extends StatelessWidget {
  const WelletMony({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('رصيدي في المحفظة', style: AppThemes.textStyle_12),
        const Spacer(),
        FittedBox(
          child: Chip(
            label: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: FittedBox(
                child: Text(
                  '${LocalData.data.getUser.money ~/ 1} ج.م',
                  style: AppThemes.textStyle_12,
                ),
              ),
            ),
            backgroundColor: Colors.white,
            elevation: 3,
          ),
        ),
      ],
    );
  }
}
