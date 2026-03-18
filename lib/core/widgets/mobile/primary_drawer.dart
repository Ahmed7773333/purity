import 'package:flutter/material.dart';
import 'package:purity/core/entities_models/icon_text_item/icon_text_item.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/presentation/mobile/contact_us/contact_us_page.dart';
import 'package:purity/presentation/mobile/invite_friend/invite_friend_page.dart';
import 'package:purity/presentation/mobile/my_orders/my_orders_page.dart';
import 'package:purity/presentation/mobile/policy/policy_page.dart';
import 'package:purity/presentation/mobile/tutorial/tutorial_page.dart';
import 'package:purity/presentation/mobile/home_layout.dart';

class PrimaryDrawer extends StatelessWidget {
  final String? activePage;
  const PrimaryDrawer({
    Key? key,
    this.activePage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      color: AppColors.primaryColor,
      child: Stack(
        alignment: Alignment.topLeft,
        children: [
          Positioned(
            top: context.height > 600 ? 400 : 300,
            left: -250,
            child: Transform(
              transform: Matrix4.rotationZ(150),
              child: Container(
                height: 260,
                width: 380,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(73),
                ),
              ),
            ),
          ),
          Positioned(
            top: context.height > 600 ? 240 : 140,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Image.asset(
                'assets/images/oil-3.png',
                height: 100,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      AppStrings.drawertitle,
                      style: AppThemes.textStyle_9,
                    ),
                  ),
                  const SizedBox(height: 30),
                  DrawerIcons(activePage: activePage),
                  const SizedBox(height: 20),
                  const Center(
                    child: EarnMorePointsButton(),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EarnMorePointsButton extends StatelessWidget {
  const EarnMorePointsButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        AppRoutes.jumpTo(context, const InviteFriendPage());
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primaryColor,
        elevation: 3,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Text(
        AppStrings.earnMorePoints,
        style: AppThemes.textStyle_9.copyWith(
          color: AppColors.primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class DrawerIcons extends StatelessWidget {
  final String? activePage;
  const DrawerIcons({
    Key? key,
    this.activePage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        padding: EdgeInsets.zero,
        itemCount: drawerItems.length,
        itemBuilder: (context, index) {
          final item = drawerItems[index];

          return Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              dense: false,
              visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
              contentPadding: EdgeInsets.zero,
              minLeadingWidth: 20,
              leading: Image.asset(
                item.icon,
                height: 20,
                width: 20,
                color: Colors.white,
              ),
              title: Text(
                item.label,
                style: AppThemes.textStyle_10.copyWith(color: Colors.white),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              onTap: () {
                _handleNavigation(context, item.label);
              },
            ),
          );
        },
      ),
    );
  }

  void _handleNavigation(BuildContext context, String label) {
    // Handle logout separately - don't close drawer first
    if (label == AppStrings.logout) {
      LocalData.data.logout(context);
      return;
    }

    // Close drawer first for other navigation
    Navigator.of(context).pop();

    if (label == activePage) return;

    switch (label) {
      case AppStrings.home:
        AppRoutes.moveTo(context, const HomeLayout(initialIndex: 0));
        break;
      case AppStrings.packages:
        AppRoutes.moveTo(context, const HomeLayout(initialIndex: 1));
        break;
      case AppStrings.cart:
        AppRoutes.moveTo(context, const HomeLayout(initialIndex: 3));
        break;
      case AppStrings.myAccount:
        AppRoutes.moveTo(context, const HomeLayout(initialIndex: 4));
        break;
      case AppStrings.myOrders:
        AppRoutes.jumpTo(context, const MyOrdersPage());
        break;
      case AppStrings.points:
        AppRoutes.jumpTo(context, const InviteFriendPage());
        break;
      case AppStrings.privies:
        AppRoutes.jumpTo(context, const PolicyPage());
        break;
      case AppStrings.contactUs:
        AppRoutes.jumpTo(context, const ContactUsPage());
        break;
      case AppStrings.howToUse:
        AppRoutes.jumpTo(context, const TutorialPage());
        break;
      default:
        AppRoutes.moveTo(context, const HomeLayout(initialIndex: 0));
        break;
    }
  }
}
