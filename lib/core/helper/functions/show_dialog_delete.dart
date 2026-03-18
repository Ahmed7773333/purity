import 'package:flutter/material.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/presentation/mobile/cart/widgets/packages_cart_item.dart';
import 'package:purity/presentation/mobile/cart/widgets/products_cart_item.dart';

Future<dynamic> showAlertDialogProductDelete(
    BuildContext bContext, int productId) {
  return showDialog(
    context: bContext,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'هل تريد حذف هذا المنتج من السلة؟',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              updateProductInCart(
                bContext,
                userId: LocalData.data.userId,
                productId: productId,
                productNum: 0,
              );
              Navigator.pop(context);
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.red),
            ),
            child: const Text('نعم'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('لا'),
          ),
        ],
      );
    },
  );
}

Future<dynamic> showAlertDialogPackageDelete(BuildContext bContext, int packageId) {
  return showDialog(
    context: bContext,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'هل تريد حذف هذا العرض من السلة؟',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              updatePackageInCart(
                bContext,
                userId: LocalData.data.userId,
                packageId: packageId,
                packageNum: 0,
              );
              Navigator.pop(context);
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.red),
            ),
            child: const Text('نعم'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('لا'),
          ),
        ],
      );
    },
  );
}
