import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/package/package.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/blocs/exports_blocs.dart';

import '../../../../core/utilities/app_strings.dart';

class PackageItem extends StatelessWidget {
  const PackageItem({
    Key? key,
    required this.package,
  }) : super(key: key);

  final Package package;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 20.0, left: 20, bottom: 10, top: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            color: Colors.grey.withOpacity(0.4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,
            child: Center(
              child: CachedNetworkImage(
                imageUrl: package.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.7),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                package.name,
                maxLines: 1,
                style: AppThemes.textStyle_13
                    .copyWith(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(
              'استبدلي ${package.oilQuantity} كيلو زيت  مستعمل بالتالي :',
              style: AppThemes.textStyle_14,
            ),
          ),
          const SizedBox(height: 5),
          ...List.generate(package.products.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: FittedBox(
                child: Row(
                  children: [
                    const SizedBox(width: 5),
                    const Icon(
                      Icons.star,
                      color: AppColors.primaryColor,
                      size: 12,
                    ),
                    Text(
                      'عدد (${package.products[index]['product_num']}) ${package.products[index]['product_name']}',
                      style: AppThemes.textStyle_14
                          .copyWith(color: AppColors.mainFontColor),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
            builder: (context, state) {
              if (state is LoadingAddPackageToCartState) {
                if (state.packageId == package.id) {
                  return const LoadingWidget(isSmall: true);
                }
              } else if (state is AddedPackageToCartState) {
                if (state.packageId == package.id) {
                  Future.delayed(Duration.zero, () async {
                    showSnackbar(context, 'تم إضافة العرض إلى السلة', true);
                  });
                }
              }
              return AddPackageToCartButton(
                onPressed: () {
                  BlocProvider.of<GetCartProductsBloc>(context).add(
                    AddPackageProductsToCartEvent(
                      userId: LocalData.data.userId,
                      packageId: package.id,
                      packageNum: 1,
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class AddPackageToCartButton extends StatelessWidget {
  const AddPackageToCartButton({
    Key? key,
    this.onPressed,
  }) : super(key: key);
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        side: const BorderSide(
          width: 1,
          color: AppColors.primaryColor,
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            AppStrings.addToCart,
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Icon(
            Icons.shopping_cart_outlined,
            size: 20,
            color: AppColors.primaryColor,
          )
        ],
      ),
    );
  }
}
