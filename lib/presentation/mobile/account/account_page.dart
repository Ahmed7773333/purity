import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:purity/core/entities_models/icon_text_item/icon_text_item.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/primary_drawer.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/presentation/mobile/contact_us/contact_us_page.dart';
import 'package:purity/presentation/mobile/invite_friend/invite_friend_page.dart';
import 'package:purity/presentation/mobile/my_orders/my_orders_page.dart';
import 'package:purity/presentation/mobile/policy/policy_page.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.sheetColor,
      body: DoubleBackToCloseApp(
        snackBar: closeSnackBar(),
        child: StackAuthContainer(
          headerHeight: 140,
          bottomHeight: 20,
          hearderColor: Colors.white,
          headerWidget: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              children: [
                FittedBox(
                  child: Text(
                    LocalData.data.getUser.name,
                    style: AppThemes.textStyle_1(20),
                  ),
                ),
                Text(
                  LocalData.data.getUser.phone,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.ltr,
                  style: AppThemes.textStyle_1(16),
                ),
              ],
            ),
          ),
          children: [
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Image.asset(
                    'assets/images/Icon ionic-ios-wallet.png',
                    height: 40,
                    width: 40,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'محفظتي',
                    style: AppThemes.textStyle_21,
                  ),
                  const Spacer(),
                  Text(
                    '${LocalData.data.getUser.money ~/ 1} ج.م',
                    style: AppThemes.textStyle_21,
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),
            // const WelletMony(),
            const SizedBox(height: 20),
            // PointsNum(points: LocalData.data.getUser.pointsNum),
            // const SizedBox(height: 20),
            // const AddressItem(),
            const MyAccountItems(),
            const SizedBox(height: 20),
            const FittedBox(
              child: EarnMorePointsButton(),
            ),
          ],
        ),
      ),
    );
  }
}

class MyAccountItems extends StatelessWidget {
  const MyAccountItems({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: myAccountItems.length,
      itemBuilder: (context, index) {
        return Row(
          children: [
            InkWell(
              onTap: () {
                switch (myAccountItems[index].label) {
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
                  case AppStrings.logout:
                    LocalData.data.logout(context);
                    break;
                  default:
                    AppRoutes.moveTo(context, const AccountPage());
                    break;
                }
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      myAccountItems[index].icon,
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      myAccountItems[index].label,
                      style: AppThemes.textStyle_21,
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
          ],
        );
      },
    );
  }
}
