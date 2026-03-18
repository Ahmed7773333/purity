import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_themes.dart';

class OrderDoneItem extends StatelessWidget {
  const OrderDoneItem({
    Key? key,
    required this.title,
    required this.subTitle,
    required this.image,
  }) : super(key: key);
  final String title;
  final String subTitle;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(
                    title,
                    style: AppThemes.textStyle_23,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    subTitle,
                    textAlign: TextAlign.center,
                    style: AppThemes.textStyle_1(16),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Image.asset(
              image,
              width: 200,
              height: 200,
            ),
          ),
        ],
      ),
    );
  }
}
