// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/invite_friend/widgets/invite_header_widget.dart';

import 'package:purity/injections_init.dart' as injections;

import '../../../blocs/get_wheel_products_bloc/get_wheel_products_bloc.dart';
import '../../../core/helper/functions/show_snackbar.dart';
import '../../../core/utilities/app_themes.dart';
import '../home_layout.dart';
import 'widgets/invite_code.dart';

class InviteFriendPage extends StatefulWidget {
  const InviteFriendPage({super.key});

  @override
  State<InviteFriendPage> createState() => _InviteFriendPageState();
}

class _InviteFriendPageState extends State<InviteFriendPage> {
  @override
  void initState() {
    BlocProvider.of<GetDataBloc>(context)
        .add(GetAllDataEvent(token: LocalData.data.getUserToken));
    super.initState();
  }

  double x = 1;
  int index = 0;
  bool isClick = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<ReplacePointsBloc>(),
      child: BlocBuilder<ReplacePointsBloc, ReplacePointsState>(
        builder: (context, state) {
          if (state is ReplacedpointsState) {
            if (state.success) {
              // int cRoll = LocalData.data.getUser.cRoll;
              // x = wheel[cRoll]["index"] + 5;
              // setState(() {});
              // Future.delayed(Duration.zero, () async {
              //   showSnackbar(context, 'تم استبدال النقاط بنجاح', true);
              // });
            } else {
              Future.delayed(Duration.zero, () async {
                showSnackbar(context, 'لم يتم استبدال النقاط', false);
              });
            }
          }

          if (state is ErrorReplacePointsState) {
            Future.delayed(Duration.zero, () async {
              showSnackbar(context, AppStrings.serverFailureMessage, false);
            });
          }
          return Scaffold(
            backgroundColor: AppColors.primaryColor,
            body: StackAuthContainer(
              headerHeight: 250,
              headerWidget: const InviteHeaderWidget(),
              titleText:
                  'لديك ${LocalData.data.getUser.inviteNum} لفات الان\nيمكنك لف العجلة عند دعوه صديق فقط',
              titleColor: AppColors.primaryColor,
              children: [
                Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    WheelWidget(),
                    Positioned(
                      top: -10,
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                          image: AssetImage(
                            "assets/images/triangle.png",
                          ),
                          fit: BoxFit.cover,
                        )),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                state is ReplacingPointsState
                    ? LoadingWidget(
                        isSmall: true,
                      )
                    : LocalData.data.getUser.inviteNum > 0 && !isClick
                        ? PrimaryButton(
                            text: "لف العجلة",
                            onPressed: () {
                              isClick = true;
                              BlocProvider.of<ReplacePointsBloc>(context).add(
                                  ReplaceAllPointsEvent(
                                      userId: LocalData.data.userId,
                                      type: wheel[LocalData.data.getUser.cRoll]
                                          ["type"],
                                      value: double.parse(
                                          wheel[LocalData.data.getUser.cRoll]
                                              ["value"])));
                            },
                          )
                        : SizedBox(),
                if (!isClick)
                  InviteCode(
                    code: LocalData.data.getUser.inviteCode,
                  )

                // ListView.builder(
                //   physics: const NeverScrollableScrollPhysics(),
                //   shrinkWrap: true,
                //   itemCount: LocalData.data.invites.length,
                //   itemBuilder: (context, i) {
                //     int friendsNum = int.parse(
                //         LocalData.data.invites[i].toString().split(':')[0]);
                //     int pointsNum = int.parse(
                //         LocalData.data.invites[i].toString().split(':')[1]);
                //     return PointsWithFriends(
                //       friendsNum: friendsNum,
                //       pointsNum: pointsNum,
                //     );
                //   },
                // ),
                // const SizedBox(height: 20),
                // Column(
                //   mainAxisSize: MainAxisSize.min,
                //   children: [
                //     Row(
                //       children: [
                //         const Text('تم دعوة', style: AppThemes.textStyle_12),
                //         const Spacer(),
                //         Text(
                //             '${LocalData.data.getUser.inviteNum}/${int.parse(LocalData.data.invites[0].toString().split(':')[0])} صديق'),
                //       ],
                //     ),
                //     LinearProgressIndicator(
                //       value: LocalData.data.getUser.inviteNum /
                //           int.parse(LocalData.data.invites[0]
                //               .toString()
                //               .split(':')[0]),
                //       minHeight: 7,
                //     ),
                //   ],
                // ),
                // const SizedBox(height: 20),
                // PointsNum(points: LocalData.data.getUser.pointsNum),
                // BlocBuilder<ReplacePointsBloc, ReplacePointsState>(
                //   builder: (context, state) {
                //     if (state is ReplacingPointsState) {
                //       return const LoadingWidget(isSmall: true);
                //     } else if (state is ErrorReplacePointsState) {
                //       Future.delayed(Duration.zero, () async {
                //         showSnackbar(context, 'لم يتم استبدال النقاط', false);
                //       });
                //     } else if (state is ReplacedpointsState) {
                //       if (state.success) {
                //         Future.delayed(Duration.zero, () async {
                //           showSnackbar(context, 'تم استبدال النقاط بنجاح', true);
                //         });
                //       } else {
                //         Future.delayed(Duration.zero, () async {
                //           showSnackbar(context, 'لم يتم استبدال النقاط', false);
                //         });
                //       }
                //     }
                //     return PrimaryButton(
                //       text: 'استبدلي النقاط',
                //       onPressed: () {
                //         BlocProvider.of<ReplacePointsBloc>(context).add(
                //             ReplaceAllPointsEvent(userId: LocalData.data.userId));
                //       },
                //     );
                //   },
                // ),
                // const WelletMony(),
                // InviteCode(code: LocalData.data.getUser.inviteCode),
                // const SizedBox(height: 20),
                // Text(
                //   '* ادعي 10 اصدقاء لتحصلي على 100ج.م هدية بعد اول عملية تبديل زيت مستعمل لفريقك، و 20 ج.م بونص ترحيبي لكل  عضو في فريقك',
                //   textAlign: TextAlign.center,
                //   style: AppThemes.errorTextStyle_1.copyWith(fontSize: 18),
                // ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class WheelWidget extends StatefulWidget {
  const WheelWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<WheelWidget> createState() => _WheelWidgetState();
}

class _WheelWidgetState extends State<WheelWidget> {
  @override
  void initState() {
    BlocProvider.of<GetWheelProductsBloc>(context)
        .add(const GetWheelProducts());

    super.initState();
  }

  double angel = 1;
  String image = "https://cdn-icons-png.flaticon.com/512/5303/5303805.png";

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReplacePointsBloc, ReplacePointsState>(
      builder: (context, state) {
        if (state is ReplacedpointsState) {
          if (state.success) {
            int cRoll = LocalData.data.getUser.cRoll;

            if (wheel[cRoll]["type"] == "product") {
              image = BlocProvider.of<GetWheelProductsBloc>(context)
                  .wheelProducts![
                      int.parse(wheel[cRoll]["value"].toString()) - 1]
                  .image;
            } else {
              image = "https://cdn-icons-png.flaticon.com/512/5303/5303805.png";
            }
            angel = wheel[cRoll]["index"] + 14;
            Future.delayed(const Duration(seconds: 5), () async {
              AppRoutes.moveTo(context, HomeLayout());

              showDialog(
                context: context,
                builder: (context) => ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: AlertDialog(
                    actions: [
                      PrimaryButton(
                        text: "متابعة",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      )
                    ],
                    actionsAlignment: MainAxisAlignment.center,
                    titlePadding: const EdgeInsets.all(0),
                    title: Image.network(
                      image,
                      height: 150,
                    ),
                    content: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        wheel[LocalData.data.getUser.cRoll]["message"],
                        textAlign: TextAlign.center,
                        style: AppThemes.textStyle_2(20),
                      ),
                    ),
                  ),
                ),
              );
            });
          } else {
            Future.delayed(Duration.zero, () async {
              showSnackbar(context, 'لم يتم استبدال النقاط', false);
            });
          }
        }
        return AnimatedRotation(
            duration: const Duration(seconds: 4),
            turns: angel,
            child: Image.asset("assets/images/wheel.png"));
      },
    );
  }
}

List wheel = [
  {
    "message": "مبرووك لقد ربحت 50 جنيه تم اضافتها الي المحفظة",
    "value": "50",
    "index": 0.19,
    "type": "money"
  },
  {
    "message": "مبرووك لقد ربحت منتج مجاني تم اضافته في السلة",
    "value": "1",
    "index": 0.06,
    "type": "product"
  },
  {
    "message": "مبرووك لقد ربحت منتج مجاني تم اضافته في السلة",
    "value": "2",
    "index": 0.31,
    "type": "product"
  },
  {
    "message": "مبرووك لقد ربحت 5 جنيه تم اضافتها الي المحفظة",
    "value": "5",
    "index": 0.68,
    "type": "money"
  },
  {
    "message": "مبرووك لقد ربحت منتج مجاني تم اضافته في السلة",
    "value": "3",
    "index": 0.56,
    "type": "product"
  },
  {
    "message": "مبرووك لقد ربحت منتج مجاني تم اضافته في السلة",
    "value": "4",
    "index": 0.8,
    "type": "product"
  },
  {
    "message": "مبرووك لقد ربحت 20 جنيه تم اضافتها الي المحفظة",
    "value": "20",
    "index": 0.43,
    "type": "money"
  },
  {
    "message": "مبرووك لقد ربحت منتج مجاني تم اضافته في السلة",
    "value": "2",
    "index": 0.31,
    "type": "product"
  },
  {
    "message": "مبرووك لقد ربحت منتج مجاني تم اضافته في السلة",
    "value": "4",
    "index": 0.8,
    "type": "product"
  },
  {
    "message": "مبرووك لقد ربحت 10 جنيه تم اضافتها الي المحفظة",
    "value": "10",
    "index": 0.94,
    "type": "money"
  },
];
