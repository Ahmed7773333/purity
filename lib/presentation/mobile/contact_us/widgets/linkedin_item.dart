import 'package:flutter/material.dart';
import 'package:purity/core/helper/functions/copy_func.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:url_launcher/url_launcher.dart';

class LinkedInItem extends StatelessWidget {
  final String linkedin;
  const LinkedInItem({
    Key? key,
    required this.linkedin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            copyText(context, linkedin);
            Uri uri = Uri.parse(linkedin);
            canLaunchUrl(uri).then(
              (value) {
                if (value == true) {
                  launchUrl(uri);
                }
              },
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/Icon awesome-linkedin.png',
                  height: 32,
                  width: 32,
                ),
                const SizedBox(width: 15),
                Text(
                  linkedin.split('.com/')[1],
                  textDirection: TextDirection.ltr,
                  style: AppThemes.textStyle_25,
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
