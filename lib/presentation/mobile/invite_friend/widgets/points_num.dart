import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_themes.dart';

class PointsNum extends StatelessWidget {
  const PointsNum({
    Key? key,
    required this.points,
  }) : super(key: key);
  final int points;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('عدد النقاط المسجلة', style: AppThemes.textStyle_12),
        const Spacer(),
        FittedBox(
          child: Chip(
            label: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: FittedBox(
                child: Text('$points', style: AppThemes.textStyle_12),
              ),
            ),
            backgroundColor: Colors.white,
            elevation: 3,
          ),
        ),
        Image.asset(
          'assets/images/points.png',
          height: 70,
          width: 60,
        ),
      ],
    );
  }
}
