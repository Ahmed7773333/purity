import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/cart/widgets/products_cart_item.dart';

class GiftProductsCartList extends StatefulWidget {
  const GiftProductsCartList({
    Key? key,
    required this.products,
  }) : super(key: key);
  final List<Cart> products;

  @override
  State<GiftProductsCartList> createState() => _GiftProductsCartListState();
}

class _GiftProductsCartListState extends State<GiftProductsCartList> {
  late List<Cart> giftCartProducts;
  @override
  void initState() {
    super.initState();
    giftCartProducts = widget.products;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
      builder: (context, state) {
        if (state is LoadedCartProductsState) {
          giftCartProducts = state.cartProducts
              .where((element) => element.isGift == "1")
              .toList();
        }
        return Column(
          children: [
            const SizedBox(height: 5),
            Row(
              children: [
                const SizedBox(width: 25),
                Text(
                  AppStrings.gifts,
                  style: AppThemes.textStyle_2(20),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                Cart cartProduct = giftCartProducts[index];
                return ProductsCartItem(
                  cartProduct: cartProduct,
                  isGift: true,
                );
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  thickness: 1,
                  color: Colors.grey,
                );
              },
              itemCount: giftCartProducts.length,
            ),
          ],
        );
      },
    );
  }
}
