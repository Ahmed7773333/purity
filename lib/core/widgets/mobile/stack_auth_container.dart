// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';

class StackAuthContainer extends StatelessWidget {
   StackAuthContainer({
    Key? key,
    this.titleText,
    this.headerHeight = 200,
    this.vPadding = 20,
    this.hPadding = 25,
    required this.children,
     this.controller,
    this.headerWidget,
    this.bgHeight,
    this.floatHeight,
    this.floatedWidget,
    this.titleColor = AppColors.mainFontColor,
    this.bottomHeight,
    this.bgBodyColor = AppColors.backgroungColor,
    this.titleWidget,
    this.hearderColor = AppColors.sheetColor,
    this.positionedWidget,
  }) : super(key: key);
  final String? titleText;
  final double headerHeight;
  final double vPadding;
  final double hPadding;
  final double? bgHeight;
  final double? floatHeight;
  final double? bottomHeight;
  final List<Widget> children;
  final Widget? headerWidget;
  final Widget? titleWidget;
  final Widget? floatedWidget;
  final Widget? positionedWidget;
  final Color titleColor;
  final Color bgBodyColor;
  final Color hearderColor;
   ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Container(
            height: bgHeight ?? context.height / 2,
            width: context.width,
            margin: EdgeInsets.only(top: vPadding),
            padding: EdgeInsets.only(top: headerHeight * 0.1),
            alignment: Alignment.topCenter,
            decoration: BoxDecoration(
              color: hearderColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(70),
                topRight: Radius.circular(70),
              ),
            ),
            child: SizedBox(
              width: context.width,
              height: headerHeight * 0.9,
              child: FittedBox(
                child: headerWidget ??
                    Image.asset(
                      'assets/images/woman_oil.png',
                      fit: BoxFit.fill,
                    ),
              ),
            ),
          ),
          SizedBox(
            height: context.height,
            width: context.width,
            child: SingleChildScrollView(
              controller: controller,
              child: Column(
                children: [
                  SizedBox(height: vPadding + headerHeight),
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: context.width,
                            padding: EdgeInsets.only(top: headerHeight * 0.1),
                            alignment: Alignment.topCenter,
                            decoration: BoxDecoration(
                              color: bgBodyColor,
                              borderRadius: BorderRadius.circular(70),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: hPadding,
                                vertical: vPadding / 2,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  titleWidget ?? const SizedBox(),
                                  titleText != null
                                      ? FittedBox(
                                          child: Text(
                                            titleText!,
                                            textAlign: TextAlign.center,
                                            style: AppThemes.textStyle_1(20)
                                                .copyWith(color: titleColor),
                                          ),
                                        )
                                      : const SizedBox(),
                                  SizedBox(height: vPadding),
                                  ...children,
                                  SizedBox(height: vPadding * 2),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: floatHeight ?? 0),
                        ],
                      ),
                      floatedWidget ?? const SizedBox(),
                    ],
                  ),
                  SizedBox(height: bottomHeight ?? 50),
                ],
              ),
            ),
          ),
          positionedWidget ?? const SizedBox(),
        ],
      ),
    );
  }
}
