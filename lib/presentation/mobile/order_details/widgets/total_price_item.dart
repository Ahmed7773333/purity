import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';

class TotalPriceItem extends StatelessWidget {
  const TotalPriceItem({
    Key? key,
    required this.totalPrice,
    required this.remainPrice,
    required this.oilPrice,
    required this.shippingPrice,
  }) : super(key: key);

  final double totalPrice;
  final double remainPrice;
  final double oilPrice;
  final double shippingPrice;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 20),
      // padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Table(
            border: const TableBorder(
              horizontalInside: BorderSide(color: Colors.black),
              verticalInside: BorderSide(color: Colors.black),
              top: BorderSide(color: Colors.black),
              bottom: BorderSide(color: Colors.black),
            ),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            textDirection: TextDirection.rtl,
            children: [
              const TableRow(
                children: [
                  Center(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'بيان الفاتورة',
                        style: AppThemes.textStyle_23,
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      'السعر',
                      style: AppThemes.textStyle_23,
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      AppStrings.totalProductsPrice,
                      style: AppThemes.textStyle_16,
                    ),
                  ),
                  Center(
                    child: Text(
                      '$totalPrice ${AppStrings.coin}',
                      style: AppThemes.textStyle_12,
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      AppStrings.totalOilPrice,
                      style: AppThemes.textStyle_16,
                    ),
                  ),
                  Center(
                    child: Text(
                      '$oilPrice ${AppStrings.coin}',
                      style: AppThemes.textStyle_12,
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      AppStrings.shippingPrice,
                      style: AppThemes.textStyle_16,
                    ),
                  ),
                  Center(
                    child: Text(
                      '$shippingPrice ${AppStrings.coin}',
                      style: AppThemes.textStyle_12,
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      AppStrings.remainPrice,
                      style: AppThemes.textStyle_16,
                    ),
                  ),
                  Center(
                    child: Text(
                      '$remainPrice ${AppStrings.coin}',
                      style: AppThemes.textStyle_12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Center(
            child: Container(
              height: 50,
              width: 200,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
              ),
              child: Center(
                child: Text(
                  'إجمالي الفاتورة ( $remainPrice جنيه)',
                  style: AppThemes.textStyle_10,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
