import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_themes.dart';

class PointsWithFriends extends StatelessWidget {
  const PointsWithFriends({
    Key? key,
    required this.friendsNum,
    required this.pointsNum,
  }) : super(key: key);
  final int friendsNum;
  final int pointsNum;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Row(
        children: [
          Text(
            'دعوة $friendsNum صديق',
            style: AppThemes.textStyle_1(20),
          ),
          const Spacer(),
          SizedBox(
            height: 50,
            width: 50,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset('assets/images/point.png'),
                Text(
                  '$pointsNum',
                  style: AppThemes.textStyle_20,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
