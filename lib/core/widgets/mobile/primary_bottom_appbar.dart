// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:purity/core/entities_models/bottom_appbar_item/bottom_appbar_item.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/num_cart_items.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';

import 'package:purity/presentation/mobile/home_layout.dart';

class PrimaryBottomAppBar extends StatelessWidget {
  PrimaryBottomAppBar({
    Key? key,
    required this.activeIndex,
    this.ke,
  }) : super(key: key);
  final int activeIndex;
  GlobalKey? ke;
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 0,
      color: Colors.white,
      child: SizedBox(
        height: 100,
        child: Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ...List.generate(5, (index) {
                if (ke != null && index == 2) {
                  return Expanded(
                    flex: 3,
                    child: Showcase(
                      targetBorderRadius: BorderRadius.circular(100),
                      disposeOnTap: true,
                      onToolTipClick: () {
                        AppRoutes.jumpTo(
                            context, const HomeLayout(initialIndex: 2));
                      },
                      onTargetLongPress: () {
                        AppRoutes.jumpTo(
                            context, const HomeLayout(initialIndex: 2));
                      },
                      onTargetDoubleTap: () {
                        AppRoutes.jumpTo(
                            context, const HomeLayout(initialIndex: 2));
                      },
                      onTargetClick: () {
                        AppRoutes.jumpTo(
                            context, const HomeLayout(initialIndex: 2));
                      },
                      keyy: ke!,
                      description: "من هنا يمكن طلب تبديل الزيت والمخلافات",
                      child: PrimaryBottomAppBarItem(
                        bottomBarItem: bottomBarItems[index],
                        isActive: activeIndex == index,
                        isFixed: index == 2,
                      ),
                    ),
                  );
                }

                return Expanded(
                  flex: index == 2 ? 3 : 2,
                  child: PrimaryBottomAppBarItem(
                    bottomBarItem: bottomBarItems[index],
                    isActive: activeIndex == index,
                    isFixed: index == 2,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class PrimaryBottomAppBarItem extends StatelessWidget {
  const PrimaryBottomAppBarItem({
    Key? key,
    required this.bottomBarItem,
    required this.isActive,
    required this.isFixed,
  }) : super(key: key);
  final BottomBarItem bottomBarItem;
  final bool isActive;
  final bool isFixed;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        switch (bottomBarItem.label) {
          case AppStrings.home:
            AppRoutes.jumpTo(context, const HomeLayout(initialIndex: 0));
            break;
          case AppStrings.packages:
            AppRoutes.moveTo(context, const HomeLayout(initialIndex: 1));
            break;
          case AppStrings.oilExchange:
            AppRoutes.jumpTo(context, const HomeLayout(initialIndex: 2));
            break;
          case AppStrings.cart:
            AppRoutes.moveTo(context, const HomeLayout(initialIndex: 3));
            break;
          case AppStrings.myAccount:
            AppRoutes.moveTo(context, const HomeLayout(initialIndex: 4));
            break;
          default:
            AppRoutes.moveTo(context, const HomeLayout(initialIndex: 0));
            break;
        }
      },
      radius: 75,
      borderRadius: BorderRadius.circular(60),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              height: 70,
              padding: const EdgeInsets.all(2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                    bottomBarItem.icon,
                    color: isActive ? AppColors.primaryColor : null,
                    width: 28,
                    height: 28,
                  ),
                  FittedBox(
                    child: Text(
                      bottomBarItem.label,
                      textAlign: TextAlign.center,
                      style: AppThemes.textStyle_5.copyWith(
                        color: isFixed
                            ? AppColors.yellowColor
                            : isActive
                                ? AppColors.primaryColor
                                : AppColors.secFontColor,
                        fontSize: isFixed ? 18 : 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomBarItem.label == AppStrings.cart
              ? NumOfCartItems(isCart: isActive)
              : const SizedBox(),
        ],
      ),
    );
  }
}
