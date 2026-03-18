import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:flutter/material.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/add_to_cart_button.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/presentation/mobile/product_details/product_details_screen.dart';

import 'package:purity/blocs/exports_blocs.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    Key? key,
    required this.product,
  }) : super(key: key);

  final Product product;

  @override
  Widget build(BuildContext context) {
    double price = product.price.toPrecision(2);
    double dicountPrice =
        (product.price * (1 - product.discount / 100)).toPrecision(2);
    return InkWell(
      onTap: () {
        AppRoutes.jumpTo(context, ProductDetailsScreen(product: product));
      },
      child: Container(
        height: 420,
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppThemes.textStyle_3(18),
                ),
                Text(
                  product.description,
                  style: AppThemes.textStyle_3(12),
                ),
                product.discount > 0
                    ? Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '$dicountPrice ${AppStrings.coin}',
                            style: AppThemes.textStyle_7.copyWith(fontSize: 18),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$price ${AppStrings.coin}',
                            style: AppThemes.textStyle_8.copyWith(
                              decoration: TextDecoration.lineThrough,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      )
                    : Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '$price ${AppStrings.coin}',
                            style: AppThemes.textStyle_7.copyWith(fontSize: 18),
                          ),
                        ],
                      ),
                BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
                  builder: (context, state) {
                    if (state is LoadingAddProductToCartState) {
                      if (state.productId == product.id) {
                        return const LoadingWidget(isSmall: true);
                      }
                    } else if (state is AddedProductToCartState) {
                      if (state.productId == product.id) {
                        Future.delayed(Duration.zero, () async {
                          showSnackbar(
                              context, 'تم إضافة المنتج إلى السلة', true);
                        });
                      }
                    }
                    return AddToCartButton(
                      onPressed: () {
                        BlocProvider.of<GetCartProductsBloc>(context).add(
                          AddToCartEvent(
                            userId: LocalData.data.userId,
                            productId: product.id,
                            productNum: 1,
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
