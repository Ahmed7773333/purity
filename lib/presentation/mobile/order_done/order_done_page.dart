import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/presentation/mobile/home_layout.dart';
import 'package:purity/presentation/mobile/invite_friend/invite_friend_page.dart';
import 'package:purity/presentation/mobile/order_done/widgets/order_done_item.dart';

class OrderDonePage extends StatelessWidget {
  const OrderDonePage({super.key, required this.orderNum});
  final int orderNum;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        AppRoutes.moveTo(context, const HomeLayout());
        return Future.value(false);
      },
      child: Scaffold(
        // backgroundColor: AppColors.backgroungColor_2,
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              pinned: true,
              floating: true,
              elevation: 3,
              backgroundColor: AppColors.primaryColor,
              toolbarHeight: 2,
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        // const OrderDoneItem(
                        //   title: 'كوكبنا أخضر',
                        //   subTitle:
                        //       'ساعدينا نتخلص من المواد\nالضارة بالبيئة ونستغل\nالطاقة المتجددة',
                        //   image: 'assets/images/earth.png',
                        // ),
                        const OrderDoneItem(
                          title: 'إحنا بنعمل أيه بالزيت المستعمل 🤔',
                          subTitle:
                              'يتم جمع الزيت المستعمل لصنع الجلسرين و الصابون و الوقود الحيوي صديق البيئة',
                          image: 'assets/images/oil-3.png',
                        ),
                        GestureDetector(
                          onTap: () {
                            // AppRoutes.jumpTo(context,
                            //     SingleOrderDetailsPage(orderId: orderNum));
                          },
                          child: OrderDoneItem(
                            title: 'رقم الطلب : $orderNum',
                            subTitle:
                                'جار مراجعة طلبكم \n سيصلكم طلبنا في أسرع وقت',
                            image: 'assets/images/delivery.png',
                          ),
                        ),
                        const SizedBox(height: 20),
                        PrimaryButton(
                          text: 'ترشيح التطبيق لصديق',
                          onPressed: () {
                            AppRoutes.jumpTo(context, const InviteFriendPage());
                          },
                        ),
                        const SizedBox(height: 10),
                        PrimaryButton(
                          text: 'العودة للرئيسية',
                          onPressed: () {
                            AppRoutes.moveTo(context, const HomeLayout());
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // bottomNavigationBar: PrimaryBottomAppBar(activeIndex: 5),
      ),
    );
  }
}
