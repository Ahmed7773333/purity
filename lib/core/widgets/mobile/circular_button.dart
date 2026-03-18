import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';

class SquareButton extends StatelessWidget {
  const SquareButton({
    Key? key,
    required this.icon,
    this.onPressed,
    this.onLongPressEnd,
    this.onLongPressStart,
  }) : super(key: key);

  final IconData icon;
  final void Function()? onPressed;
  final Function(LongPressStartDetails)? onLongPressStart;
  final void Function(LongPressEndDetails)? onLongPressEnd;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      margin: const EdgeInsets.all(5),
      child: GestureDetector(
        onLongPressStart: onLongPressStart,
        onLongPressEnd: onLongPressEnd,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          onPressed: onPressed,
          child: Icon(
            icon,
            size: 25,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
