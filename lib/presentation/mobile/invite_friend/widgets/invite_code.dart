import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:share_plus/share_plus.dart';

class InviteCode extends StatelessWidget {
  const InviteCode({
    Key? key,
    required this.code,
  }) : super(key: key);
  final String code;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        PrimaryButton(
          text: 'دعوة صديق',
          onPressed: () {
            Share.share(
                '''سجلي في Purity عن طريق كود الدعوة: $code  واحصلي على 20 جنيه هدية، و مع كل صديق هيتم دعوتة عن طريقك تقدري تلفي عجلة الحظ و تكسبي هدايا كتييير من الماركت 🥰🥰 مع أول عملية تبديل مخلفات 
                رابط التطبيق على جوجل بلاي : ${LocalData.data.androidAppLink}
                رابط الموقع الالكتروني : ${LocalData.data.webLink}''');
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const Text('كود الدعوة', style: AppThemes.textStyle_12),
            const Spacer(),
            InkWell(
              onLongPress: () {
                copyCode(context, code);
              },
              onTap: () {
                copyCode(context, code);
              },
              child: FittedBox(
                child: Chip(
                  label: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: FittedBox(
                      child: Row(
                        children: [
                          Text(code, style: AppThemes.textStyle_12),
                          const SizedBox(width: 10),
                          const Icon(
                            Icons.copy_rounded,
                            size: 22,
                            color: AppColors.descFontColor,
                          )
                        ],
                      ),
                    ),
                  ),
                  backgroundColor: Colors.white,
                  elevation: 3,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Future<void> copyCode(BuildContext context, String code) async {
  Clipboard.setData(ClipboardData(text: code));
  HapticFeedback.vibrate();
  final scaffold = ScaffoldMessenger.of(context);
  scaffold.showSnackBar(
    SnackBar(
      content: const Text('تم نسخ كود الدعوة'),
      action: SnackBarAction(
          label: 'حسناً', onPressed: scaffold.hideCurrentSnackBar),
    ),
  );
  await Future.delayed(const Duration(seconds: 2));
  scaffold.clearSnackBars();
}
