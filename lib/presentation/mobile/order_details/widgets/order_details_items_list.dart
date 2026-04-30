import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/order_details/widgets/order_address_item.dart';
import 'package:purity/presentation/mobile/order_details/widgets/order_details_item.dart';
import 'package:purity/presentation/mobile/order_details/widgets/total_price_item.dart';

import '../../order_done/order_done_page.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/presentation/mobile/home_layout.dart';

void _showOrderConfirmationDialog(
  BuildContext context,
  int oilQuantity,
  VoidCallback onConfirm,
) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'قبل تأكيد الطلب',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Oil quantity message
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                  children: [
                    const TextSpan(text: 'كمية الزيت اللتي سنقوم بتحصيلها هي '),
                    TextSpan(
                      text: '$oilQuantity',
                      style: const TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const TextSpan(
                      text: ' كيلو',
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Correct option
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: AppColors.primaryColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'اذا كانت هذه الكمية صحيحة يرجي الضغط علي تاكيد الطلب',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Wrong option
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.errorColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.cancel,
                      color: AppColors.errorColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'اذا كانت هذه الكمية خاطئة يرجي الضغط علي تعديل الكمية',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        onConfirm();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'تأكيد الطلب',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        Navigator.of(
                          context,
                        ).popUntil((route) => route.isFirst);
                        HomeLayoutState.current?.changeTab(3);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.errorColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'تعديل الكمية',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

class OrderDetailsItemsList extends StatelessWidget {
  final String phone;
  final String city;
  final String address;
  final String location;
  final String date;

  final double shippingPrice;
  final String zoneId;
  final String areaId;

  const OrderDetailsItemsList({
    Key? key,
    required this.phone,
    required this.city,
    required this.address,
    required this.location,
    required this.date,
    required this.shippingPrice,
    required this.zoneId,
    required this.areaId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
      builder: (context, state) {
        return BlocBuilder<GetExchangesBloc, GetExchangesState>(
          builder: (context, estate) {
            if (state is LoadedCartProductsState &&
                estate is LoadedExchangesState) {
              if (state.totalPackagesNum + state.totalProductsNum > 0) {
                double notDoneExchangesPrice = 0;
                int notDoneExchangesNum = 0;
                for (var exchange in estate.exchanges) {
                  if (exchange.done == 0) {
                    notDoneExchangesPrice += exchange.price;
                    notDoneExchangesNum += exchange.quantity;
                  }
                }
                double totalPrice =
                    state.totalProductsPrice + state.totalPackagesPrice;

                final actualShippingPrice = shippingPrice;

                double remainPrice =
                    (totalPrice + actualShippingPrice) - notDoneExchangesPrice;
                if (remainPrice < 0) {
                  remainPrice = 0 + actualShippingPrice;
                }
                return Column(
                  children: [
                    OrderAddressItem(address: address),
                    OrderDetailsItem(
                      title: AppStrings.products,
                      itemsPrice: state.totalProductsPrice.toPrecision(2),
                      itemsNum: state.totalProductsNum,
                    ),
                    OrderDetailsItem(
                      title: AppStrings.packages,
                      itemsPrice: state.totalPackagesPrice.toPrecision(2),
                      itemsNum: state.totalPackagesNum,
                    ),
                    OrderDetailsItem(
                      title: AppStrings.oilQuantity,
                      itemsPrice: notDoneExchangesPrice.toPrecision(2),
                      itemsNum: notDoneExchangesNum,
                      isOil: true,
                    ),
                    TotalPriceItem(
                      totalPrice: totalPrice.toPrecision(2),
                      remainPrice: remainPrice.toPrecision(2),
                      oilPrice: notDoneExchangesPrice.toPrecision(2),
                      shippingPrice: actualShippingPrice,
                    ),
                    const SizedBox(height: 20),
                    BlocConsumer<AddOrderBloc, AddOrderState>(
                      listener: (context, addState) {
                        if (addState is LoadedAddOrderState) {
                          showSnackbar(context, 'تم إرسال الطلب بنجاح', true);
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            AppRoutes.jumpTo(
                              context,
                              OrderDonePage(orderNum: addState.orderNum),
                            );
                          });
                        } else if (addState is ErrorAddOrderState) {
                          showSnackbar(context, addState.message, false);
                        }
                      },
                      builder: (context, addState) {
                        if (addState is LoadingAddOrderState) {
                          return const LoadingWidget(isSmall: true);
                        }
                        return PrimaryButton(
                          text: AppStrings.orderConfirm,
                          onPressed: () {
                            _showOrderConfirmationDialog(
                              context,
                              notDoneExchangesNum,
                              () {
                                BlocProvider.of<AddOrderBloc>(context).add(
                                  MakeOrderEvent(
                                    userId: LocalData.data.userId,
                                    address: address.isEmpty
                                        ? location
                                        : address,
                                    city: city,
                                    location: location.isEmpty
                                        ? "no location"
                                        : location,
                                    arriveTime: date,
                                    phone: phone.length < 10 ? null : phone,
                                    oil: notDoneExchangesNum.toInt(),
                                    earn: notDoneExchangesPrice,
                                    shippingPrice: actualShippingPrice,
                                    zoneId: zoneId,
                                    areaId: areaId,
                                    requiredUserMoney: remainPrice,
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                  ],
                );
              }
            } else if (state is LoadingCartProductsState) {
              return const LoadingWidget();
            }
            return const OrderDetailsEmpty();
          },
        );
      },
    );
  }
}

class OrderDetailsEmpty extends StatelessWidget {
  const OrderDetailsEmpty({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
      child: Column(
        children: [
          Text(
            AppStrings.noProductsInCart,
            textAlign: TextAlign.center,
            style: AppThemes.textStyle_1(20),
          ),
          const SizedBox(height: 30),
          Text(
            AppStrings.addProductsInCart,
            textAlign: TextAlign.center,
            style: AppThemes.textStyle_1(16),
          ),
        ],
      ),
    );
  }
}
