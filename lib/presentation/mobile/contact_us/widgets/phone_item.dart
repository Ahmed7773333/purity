import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
 import 'package:url_launcher/url_launcher.dart';

class PhoneItem extends StatelessWidget {
  final String phone;
  const PhoneItem({
    Key? key,
    required this.phone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () async {
           // copyText(context, phone);
            Uri uri = Uri(scheme: 'tel', path: phone);
            await canLaunchUrl(uri).then(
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
                  Icons.phone_outlined,
                  size: 32,
                  color: AppColors.greenColor,
                ),
                const SizedBox(width: 15),
                Text(
                  phone,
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
