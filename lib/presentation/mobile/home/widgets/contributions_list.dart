import 'package:flutter/material.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/presentation/mobile/home/widgets/contribution_item.dart';

class ContributionsList extends StatelessWidget {
  const ContributionsList({
    Key? key,
    this.exchange,
  }) : super(key: key);
  final Exchange? exchange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 15,
      ),
      child: Column(
        children: [
          SizedBox(
            height: 50,
            width: context.width,
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                Positioned(
                  right: 40,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.4),
                          blurRadius: 7,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 17),
                        FittedBox(
                          child: Text(
                            AppStrings.contributionTitle,
                            textAlign: TextAlign.center,
                            style: AppThemes.textStyle_14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.4),
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    '${LocalData.data.getUser.realQuantitiy} ${AppStrings.kilo}',
                    style: AppThemes.textStyle_13,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              ContributionItem(
                flex: 6,
                image: 'assets/svgs/water.svg',
                text:
                    '${LocalData.data.getUser.realQuantitiy} ${AppStrings.waterLiter}',
              ),
              ContributionItem(
                flex: 5,
                image: 'assets/svgs/tree.svg',
                text:
                    '${LocalData.data.getUser.exchangesNum} ${AppStrings.tree}',
                // '${LocalData.data.getUser.oilQuantity * 1000} ${AppStrings.agricultureWater}',
              ),
              const ContributionItem(
                flex: 5,
                image: 'assets/svgs/fuel.svg',
                text: AppStrings.fuel,
                // '${LocalData.data.getUser.oilQuantity * 1000} ${AppStrings.fuel}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
