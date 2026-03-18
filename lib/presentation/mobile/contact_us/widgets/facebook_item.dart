import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:url_launcher/url_launcher.dart';

class FacebookItem extends StatelessWidget {
  final String face;
  const FacebookItem({
    Key? key,
    required this.face,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: ()async {
           // copyText(context, face);
            Uri uri = Uri.parse(face);
           await canLaunchUrl(uri).then(
              (value)async {
                if (value == true) {
                  await launchUrl(uri);
                }
              },
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/Icon awesome-facebook-square.png',
                  height: 32,
                  width: 32,
                ),
                const SizedBox(width: 15),
                Text(
                  face.split('.com/')[1],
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
