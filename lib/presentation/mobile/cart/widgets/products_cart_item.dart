import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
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

import '../../../../core/helper/functions/show_snackbar.dart';

class ProductsCartItem extends StatefulWidget {
  const ProductsCartItem({
    Key? key,
    required this.cartProduct,
    required this.isGift,
  }) : super(key: key);

  final Cart cartProduct;
  final bool isGift;

  @override
  State<ProductsCartItem> createState() => _ProductsCartItemState();
}

class _ProductsCartItemState extends State<ProductsCartItem> {
  late TextEditingController controller;
  @override
  void initState() {
    controller = TextEditingController()
      ..text = widget.cartProduct.productNum.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double price = widget.cartProduct.product.price.toPrecision(2);
    double dicountPrice = (widget.cartProduct.product.price *
            (1 - widget.cartProduct.product.discount / 100))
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
                imageUrl: widget.cartProduct.product.image,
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
                  widget.cartProduct.product.name,
                  overflow: TextOverflow.ellipsis,
                  style: AppThemes.textStyle_3(14),
                ),
                Text(
                  widget.cartProduct.product.description,
                  style: AppThemes.textStyle_3(9),
                ),
                widget.cartProduct.product.discount > 0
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
          if (!widget.isGift)
            BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
              builder: (context, state) {
                if (state is LoadingUpdateProductToCartState) {
                  if (widget.cartProduct.productId == state.productId) {
                    return const Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: LoadingWidget(isSmall: true),
                    );
                  }
                } else if (state is UpdatedProductToCartState) {
                  if (widget.cartProduct.productId == state.productId) {
                    return const Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: LoadingWidget(isSmall: true),
                    );
                  }
                } else if (state is LoadedCartProductsState) {
                  for (var c in state.cartProducts) {
                    if (c.productNum == 0) {
                      BlocProvider.of<GetCartProductsBloc>(context).add(
                          GetAllCartProductsEvent(
                              userId: LocalData.data.userId));
                    }
                    if (c.productId == widget.cartProduct.productId) {
                      controller.text = c.productNum.toString();
                    }
                  }
                } else if (state is ErrorCartProductsState) {
                  Future.delayed(const Duration(milliseconds: 180), () async {
                    showSnackbar(context, "هذه اخر قطعة!", false);
                  });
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
                                updateProductInCart(
                                  context,
                                  userId: LocalData.data.userId,
                                  productId: widget.cartProduct.productId,
                                  productNum: int.parse(controller.text),
                                );
                              }
                            },
                            icon: Icons.add,
                          ),
                          SizedBox(
                            width: 25,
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
                                updateProductInCart(
                                  context,
                                  userId: LocalData.data.userId,
                                  productId: widget.cartProduct.productId,
                                  productNum: int.parse(controller.text),
                                );
                              } else if (int.parse(controller.text) == 1) {
                                showAlertDialogProductDelete(
                                    context, widget.cartProduct.productId);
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
                          showAlertDialogProductDelete(
                              context, widget.cartProduct.productId);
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

updateProductInCart(BuildContext context,
    {required int userId, required int productId, required int productNum}) {
  BlocProvider.of<GetCartProductsBloc>(context).add(UpdateProductToCartEvent(
    userId: userId,
    productId: productId,
    productNum: productNum,
  ));
}
