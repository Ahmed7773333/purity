import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:url_launcher/url_launcher.dart';

class WebSiteItem extends StatelessWidget {
  final String web;
  const WebSiteItem({
    Key? key,
    required this.web,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
           // copyText(context, web);
            Uri uri = Uri.parse(web);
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
                const Icon(
                  Icons.language,
                  size: 32,
                  color: AppColors.greenColor,
                ),
                const SizedBox(width: 15),
                Text(
                  web,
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
