import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/blocs/exports_blocs.dart';

class TotalPriceInCart extends StatelessWidget {
  const TotalPriceInCart({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double totalProductsPrice = 0;
    double totalPackagesPrice = 0;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.sheetColor,
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            offset: const Offset(0, 5),
            color: AppColors.bordrColor.withOpacity(0.4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ملخص سلة التسوق'),
          const Divider(thickness: 2),
          Center(
            child: BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
              builder: (context, state) {
                if (state is LoadedCartProductsState) {
                  totalProductsPrice = state.totalProductsPrice;
                  totalPackagesPrice = state.totalPackagesPrice;
                }
                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),
                  margin: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                  child: Text(
                    'اجمالي السعر  ${(totalProductsPrice + totalPackagesPrice).toStringAsFixed(2)} ${AppStrings.coin}',
                    style: AppThemes.textStyle_10,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
