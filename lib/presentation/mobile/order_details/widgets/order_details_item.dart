import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/presentation/mobile/cart/cart_page.dart';
import 'package:purity/presentation/mobile/exchange/exchange_page.dart';

class OrderDetailsItem extends StatelessWidget {
  const OrderDetailsItem({
    Key? key,
    required this.itemsNum,
    required this.itemsPrice,
    required this.title,
    this.isOil = false,
  }) : super(key: key);

  final int itemsNum;
  final double itemsPrice;
  final String title;
  final bool isOil;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppThemes.textStyle_18,
              ),
              InkWell(
                onTap: () {
                  isOil
                      ? AppRoutes.goTo(context, const ExchangePage())
                      : AppRoutes.goTo(context, const CartPage());
                },
                child: const Row(
                  children: [
                    Text(
                      AppStrings.edit,
                      style: AppThemes.textStyle_12,
                    ),
                    Icon(
                      Icons.edit_note_rounded,
                      size: 30,
                      color: AppColors.primaryColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isOil ? AppStrings.quantity : AppStrings.num,
                style: AppThemes.textStyle_1(20),
              ),
              Text(
                '$itemsNum${isOil ? ' كجم' : ''}',
                style: AppThemes.textStyle_12,
              ),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.price,
                style: AppThemes.textStyle_1(20),
              ),
              Text(
                '$itemsPrice ${AppStrings.coin}',
                style: AppThemes.textStyle_12,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
