import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_themes.dart';

class WhatsAppItem extends StatelessWidget {
  final String phone;
  const WhatsAppItem({
    super.key,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () async {
            final Uri whatsappUrl = Uri.parse("https://wa.me/$phone?text=${Uri.encodeComponent("مرحباً")}");
            
            if (await canLaunchUrl(whatsappUrl)) {
              await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
            } else {
              // ignore: use_build_context_synchronously
              showSnackbar(context, 'يرجى تثبيت الواتس آب أو التأكد من توفر تطبيق يدعم الروابط', false);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/Icon awesome-whatsapp.png',
                  height: 32,
                  width: 32,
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
