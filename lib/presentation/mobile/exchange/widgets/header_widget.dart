import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/coins-2.png', height: 75),
            const SizedBox(width: 10),
            Container(
              height: 30,
              width: 30,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryColor,
              ),
              child: const Icon(
                Icons.arrow_back,
                color: AppColors.sheetColor,
                size: 29,
              ),
            ),
            const SizedBox(width: 15),
            Image.asset('assets/images/oil-3.png', height: 75),
          ],
        ),
      ],
    );
  }
}
