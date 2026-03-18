import 'package:flutter/material.dart';
import 'package:flutter_launch/flutter_launch.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_themes.dart';

class WhatsAppItem extends StatelessWidget {
  final String phone;
  const WhatsAppItem({
    Key? key,
    required this.phone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () async {
            //copyText(context, phone);
            // Uri uri = Uri.parse(phone);
            // await canLaunchUrl(uri).then(
            //   (value) async{
            //     if (value == true) {
            //       await  launchUrl(uri);
            //     }
            //   },
            // );

            ////////
            bool whatsapp = await FlutterLaunch.hasApp(name: "whatsapp");

            if (whatsapp) {
              await FlutterLaunch.launchWhatsapp(
                  phone: phone, message: "مرحباً");
            } else {
              // ignore: use_build_context_synchronously
              showSnackbar(context, 'يرجى تثبيت الواتس آب', false);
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
