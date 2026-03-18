import 'package:flutter/material.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/presentation/mobile/home_layout.dart';
import 'package:purity/presentation/mobile/home/widgets/contributions_list.dart';

class ExchangeDonePage extends StatelessWidget {
  const ExchangeDonePage({super.key, required this.exchange});
  final Exchange exchange;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: context.height,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              width: context.width,
              height: context.height * 0.3,
              color: AppColors.backgroungColor_3,
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: context.width,
                height: context.height * 0.25,
                child: FittedBox(
                    child: Image.asset(
                  'assets/images/woman.png',
                )),
              ),
            ),
            Positioned(
              top: context.height * 0.3,
              child: Container(
                width: context.width,
                height: context.height * 0.2,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'مبروك تم إضافة ${exchange.price} جنيه في المحفظة',
                      style: AppThemes.textStyle_1(18),
                    ),
                    const Text(
                      'بإمكانك إستبدال منتجات من المتجر',
                      style: AppThemes.textStyle_12,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: context.height * 0.50,
              child: Container(
                width: context.width,
                height: context.height * 0.50,
                decoration: const BoxDecoration(
                  color: AppColors.sheetColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                    topRight: Radius.circular(60),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ContributionsList(exchange: exchange),
                      PrimaryButton(
                        text: "متابعة الي المتحر",
                        style: AppThemes.textStyle_10,
                        onPressed: () {
                          AppRoutes.moveTo(context, const HomeLayout());
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
