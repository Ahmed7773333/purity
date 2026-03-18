import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'package:purity/core/helper/functions/show_dialog_delete.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/circular_button.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/blocs/exports_blocs.dart';

class PackagesCartItem extends StatefulWidget {
  const PackagesCartItem({
    Key? key,
    required this.cartPackage,
  }) : super(key: key);

  final PackagesCart cartPackage;

  @override
  State<PackagesCartItem> createState() => _PackagesCartItemState();
}

class _PackagesCartItemState extends State<PackagesCartItem> {
  late TextEditingController controller;
  @override
  void initState() {
    controller = TextEditingController()
      ..text = widget.cartPackage.packageNum.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double price = widget.cartPackage.package.price.toPrecision(2);
    double dicountPrice = (widget.cartPackage.package.price *
            (1 - widget.cartPackage.package.discount / 100))
        .toPrecision(2);
    return Container(
      height: 85,
      width: context.width,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: SizedBox(
              height: 75,
              width: 75,
              child: CachedNetworkImage(
                imageUrl: widget.cartPackage.package.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.cartPackage.package.name,
                  style: AppThemes.textStyle_3(14),
                ),
                widget.cartPackage.package.discount > 0
                    ? Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '$dicountPrice ${AppStrings.coin}',
                            style: AppThemes.textStyle_7,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$price ${AppStrings.coin}',
                            style: AppThemes.textStyle_8.copyWith(
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      )
                    : Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '$price ${AppStrings.coin}',
                            style: AppThemes.textStyle_7,
                          ),
                        ],
                      ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
            builder: (context, state) {
              if (state is LoadingUpdatePackageToCartState) {
                if (widget.cartPackage.packageId == state.packageId) {
                  return const Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: LoadingWidget(isSmall: true),
                  );
                }
              } else if (state is UpdatedPackageToCartState) {
                if (widget.cartPackage.packageId == state.packageId) {
                  return const Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: LoadingWidget(isSmall: true),
                  );
                }
              } else if (state is LoadedCartProductsState) {
                for (var c in state.cartPackages) {
                  if (c.packageNum == 0) {
                    BlocProvider.of<GetCartProductsBloc>(context).add(
                        GetAllCartProductsEvent(userId: LocalData.data.userId));
                  }
                  if (c.packageId == widget.cartPackage.packageId) {
                    controller.text = c.packageNum.toString();
                  }
                }
              }
              return FittedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        SquareButton(
                          onPressed: () async {
                            if (int.parse(controller.text) < 9999) {
                              controller.text =
                                  (int.parse(controller.text) + 1).toString();
                              updatePackageInCart(
                                context,
                                userId: LocalData.data.userId,
                                packageId: widget.cartPackage.packageId,
                                packageNum: int.parse(controller.text),
                              );
                            }
                          },
                          icon: Icons.add,
                        ),
                        SizedBox(
                          width: 30,
                          child: Center(
                            child: Text(
                              controller.text,
                              style: AppThemes.textStyle_16,
                            ),
                          ),
                        ),
                        SquareButton(
                          onPressed: () {
                            if (int.parse(controller.text) > 1) {
                              controller.text =
                                  (int.parse(controller.text) - 1).toString();
                              updatePackageInCart(
                                context,
                                userId: LocalData.data.userId,
                                packageId: widget.cartPackage.packageId,
                                packageNum: int.parse(controller.text),
                              );
                            } else if (int.parse(controller.text) == 1) {
                              showAlertDialogPackageDelete(
                                  context, widget.cartPackage.packageId);
                            }
                          },
                          icon: Icons.remove,
                        ),
                      ],
                    ),
                    TextButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {
                        showAlertDialogPackageDelete(
                            context, widget.cartPackage.packageId);
                      },
                      child: Row(
                        children: [
                          Text(
                            'حذف',
                            style: AppThemes.errorTextStyle_1
                                .copyWith(fontSize: 16),
                          ),
                          const Icon(
                            Icons.delete_outline_rounded,
                            color: AppColors.errorColor,
                            size: 22,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

updatePackageInCart(BuildContext context,
    {required int userId, required int packageId, required int packageNum}) {
  BlocProvider.of<GetCartProductsBloc>(context).add(UpdatePackageToCartEvent(
    userId: userId,
    packageId: packageId,
    packageNum: packageNum,
  ));
}
