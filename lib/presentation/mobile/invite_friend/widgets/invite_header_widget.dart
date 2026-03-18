import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';

class InviteHeaderWidget extends StatelessWidget {
  const InviteHeaderWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, right: 20, left: 20),
      child: Column(
        children: [
          Text(
            AppStrings.earnInitePoints,
            style: AppThemes.textStyle_1(20),
          ),
          Image.asset(
            'assets/images/invite-friend.png',
            height: 150,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
