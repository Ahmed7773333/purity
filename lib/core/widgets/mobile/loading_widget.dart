import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    Key? key,
    this.isSmall = false,
  }) : super(key: key);
  final bool isSmall;
  @override
  Widget build(BuildContext context) {
    return isSmall
        ? const Center(
            child: SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            ),
          )
        : const Column(
            children: [
              SizedBox(height: 25),
              Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              ),
              SizedBox(height: 25),
            ],
          );
  }
}
