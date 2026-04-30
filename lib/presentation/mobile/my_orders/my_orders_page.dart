import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/order_details/single_order_details_page.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          injections.inj<GetOrdersBloc>()
            ..add(GetAllOrdersEvent(userId: LocalData.data.userId)),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: StackAuthContainer(
          headerHeight: 100,
          bgHeight: 150,
          headerWidget: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Card(
                  elevation: 1,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                    child: Text(
                      AppStrings.myOrders,
                      style: AppThemes.textStyle_12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomHeight: 0,
          bgBodyColor: Colors.white,
          positionedWidget: Positioned(
            left: 20,
            top: 200,
            child: Image.asset('assets/images/myorder-image.png', width: 60),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 60),
              child: BlocBuilder<GetOrdersBloc, GetOrdersState>(
                builder: (context, state) {
                  if (state is LoadedOrdersState) {
                    return state.orders.isNotEmpty
                        ? ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  (state.orders[index].done == 1 &&
                                          state.orders[index - 1].done == 0)
                                      ? const Padding(
                                          padding: EdgeInsets.all(10),
                                          child: Center(
                                            child: Chip(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 5,
                                              ),
                                              backgroundColor: Colors.amber,
                                              label: Text('مكتمل'),
                                            ),
                                          ),
                                        )
                                      // : index == 0
                                      //     ? const Center(
                                      //         child: Chip(
                                      //           backgroundColor: Colors.amber,
                                      //           label: Text('حالية'),
                                      //         ),
                                      //       )
                                      : const SizedBox(),
                                  InkWell(
                                    onTap: () {
                                      AppRoutes.jumpTo(
                                        context,
                                        SingleOrderDetailsPage(
                                          orderId: state.orders[index].id ?? 0,
                                        ),
                                      );
                                    },
                                    child: Container(
                                      height: 120,
                                      width: double.infinity,
                                      color: AppColors.sheetColor,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Text(
                                            'رقم الطلب : ${state.orders[index].orderNum}',
                                            style: AppThemes.textStyle_22,
                                          ),
                                          Text(
                                            'حالة الطلب : ${state.orders[index].status}',
                                            style: AppThemes.textStyle_21,
                                          ),
                                          Text(
                                            'تاريخ الطلب : ${state.orders[index].createdAt.substring(0, 16).replaceAll(RegExp(r'-'), '/').replaceAll(RegExp(r' '), '_')}',
                                            style: AppThemes.textStyle_21,
                                          ),
                                          Text(
                                            'موعد التوصيل : ${state.orders[index].arriveTime.replaceAll(RegExp(r'-'), '/')}',
                                            style: AppThemes.textStyle_21,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                            separatorBuilder: (context, index) {
                              if (state.orders[index + 1].done == 1 &&
                                  state.orders[index].done == 0) {
                                return const SizedBox();
                              }
                              return const Divider(thickness: 3);
                            },
                            itemCount: state.orders.length,
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 50,
                            ),
                            child: Text(
                              AppStrings.noOrdersInMyOrders,
                              textAlign: TextAlign.center,
                              style: AppThemes.textStyle_1(20),
                            ),
                          );
                  } else if (state is LoadingOrdersState) {
                    return const LoadingWidget();
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
