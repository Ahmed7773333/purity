import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/cart/widgets/packages_cart_item.dart';

class PackagesCartList extends StatefulWidget {
  const PackagesCartList({
    Key? key,
    required this.packages,
  }) : super(key: key);
  final List<PackagesCart> packages;

  @override
  State<PackagesCartList> createState() => _PackagesCartListState();
}

class _PackagesCartListState extends State<PackagesCartList> {
  late List<PackagesCart> cartPackages;
  @override
  void initState() {
    super.initState();
    cartPackages = widget.packages;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
      builder: (context, state) {
        if (state is LoadedCartProductsState) {
          cartPackages = state.cartPackages;
        }
        return Column(
          children: [
            const SizedBox(height: 5),
            Container(
              height: 50,
              color: Colors.grey.withOpacity(0.1),
              child: Row(
                children: [
                  const SizedBox(width: 25),
                  Text(
                    AppStrings.packages,
                    style: AppThemes.textStyle_2(20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                PackagesCart cartPackage = cartPackages[index];
                return PackagesCartItem(cartPackage: cartPackage);
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  thickness: 1,
                  color: Colors.grey,
                );
              },
              itemCount: cartPackages.length,
            ),
          ],
        );
      },
    );
  }
}
