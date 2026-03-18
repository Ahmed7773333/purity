import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/cart/widgets/products_cart_item.dart';

class ProductsCartList extends StatefulWidget {
  const ProductsCartList({
    Key? key,
    required this.products,
  }) : super(key: key);
  final List<Cart> products;

  @override
  State<ProductsCartList> createState() => _ProductsCartListState();
}

class _ProductsCartListState extends State<ProductsCartList> {
  late List<Cart> cartProducts;
  @override
  void initState() {
    super.initState();
    cartProducts = widget.products;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
      builder: (context, state) {
        if (state is LoadedCartProductsState) {
          cartProducts = state.cartProducts
              .where((element) => element.isGift == "0")
              .toList();
        }
        return Column(
          children: [
            const SizedBox(height: 5),
            Row(
              children: [
                const SizedBox(width: 25),
                Text(
                  AppStrings.products,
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
                Cart cartProduct = cartProducts[index];
                return ProductsCartItem(
                    cartProduct: cartProduct, isGift: false);
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  thickness: 1,
                  color: Colors.grey,
                );
              },
              itemCount: cartProducts.length,
            ),
          ],
        );
      },
    );
  }
}
