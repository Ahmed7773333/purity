import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';

class ContributionItem extends StatelessWidget {
  const ContributionItem({
    Key? key,
    required this.text,
    required this.image,
    required this.flex,
  }) : super(key: key);
  final String text;
  final String image;
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SizedBox(
              width: text == AppStrings.fuel ? 50 : 70,
              child: SvgPicture.asset(
                image,
                height: 70,
                width: 50,
                fit: BoxFit.contain,
              ),
            ),
            Column(
              children: [
                const SizedBox(height: 53),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.7),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: FittedBox(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: AppThemes.textStyle_6,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
