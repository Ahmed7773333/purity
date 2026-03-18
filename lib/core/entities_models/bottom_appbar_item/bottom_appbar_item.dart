import 'package:purity/core/utilities/app_strings.dart';

class BottomBarItem {
  final String icon;
  final String label;

  BottomBarItem({
    required this.icon,
    required this.label,
  });
}

List<BottomBarItem> bottomBarItems = [
  BottomBarItem(
    icon: 'assets/svgs/home-icon.svg',
    label: AppStrings.home,
  ),
  BottomBarItem(
    icon: 'assets/svgs/gift-icon.svg',
    label: AppStrings.packages,
  ),
  BottomBarItem(
    icon: 'assets/svgs/plus-icon.svg',
    label: AppStrings.oilExchange,
  ),
  BottomBarItem(
    icon: 'assets/svgs/shopping-cart-icon.svg',
    label: AppStrings.cart,
  ),
  BottomBarItem(
    icon: 'assets/svgs/account-icon.svg',
    label: AppStrings.myAccount,
  ),
];
