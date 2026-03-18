import 'package:purity/core/utilities/app_strings.dart';

class IconTextItem {
  final String icon;
  final String label;

  IconTextItem({
    required this.icon,
    required this.label,
  });
}

List<IconTextItem> drawerItems = [
  IconTextItem(
    icon: 'assets/icons/Icon feather-home-5.png',
    label: AppStrings.home,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon feather-gift-4.png',
    label: AppStrings.packages,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon feather-shopping-cart-10.png',
    label: AppStrings.cart,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon awesome-coins.png',
    label: AppStrings.points,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon material-account-circle-4.png',
    label: AppStrings.myAccount,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon awesome-wpforms.png',
    label: AppStrings.myOrders,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon feather-headphones.png',
    label: AppStrings.contactUs,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon feather-file-text.png',
    label: AppStrings.privies,
  ),
  IconTextItem(
    icon: 'assets/images/Icon feather-file-text.png',
    label: AppStrings.howToUse,
  ),
  IconTextItem(
    icon: 'assets/icons/Icon feather-log-out.png',
    label: AppStrings.logout,
  ),
];

List<IconTextItem> myAccountItems = [
  IconTextItem(
    icon: 'assets/images/Icon awesome-wpforms.png',
    label: AppStrings.myOrders,
  ),
  IconTextItem(
    icon: 'assets/images/Icon awesome-coins.png',
    label: AppStrings.points,
  ),
  IconTextItem(
    icon: 'assets/images/Icon feather-headphones.png',
    label: AppStrings.contactUs,
  ),
  IconTextItem(
    icon: 'assets/images/Icon feather-file-text.png',
    label: AppStrings.privies,
  ),
  IconTextItem(
    icon: 'assets/images/Icon feather-log-out.png',
    label: AppStrings.logout,
  ),
];
