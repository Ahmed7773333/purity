import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_themes.dart';
 import 'package:url_launcher/url_launcher.dart';

class MailItem extends StatelessWidget {
  final String mail;
  const MailItem({
    Key? key,
    required this.mail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
           // copyText(context, mail);
            Uri uri = Uri(scheme: 'mailto', path: mail);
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
                  'assets/images/Icon simple-gmail.png',
                  height: 32,
                  width: 32,
                ),
                const SizedBox(width: 15),
                Text(
                  mail,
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
