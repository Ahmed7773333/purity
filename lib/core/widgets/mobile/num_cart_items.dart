import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/blocs/exports_blocs.dart';

class NumOfCartItems extends StatefulWidget {
  const NumOfCartItems({
    Key? key,
    required this.isCart,
  }) : super(key: key);
  final bool isCart;

  @override
  State<NumOfCartItems> createState() => _NumOfCartItemsState();
}

class _NumOfCartItemsState extends State<NumOfCartItems> {
  int totalProductsNum = 0;
  int totalPackagesNum = 0;

  @override
  void initState() {
    BlocProvider.of<GetCartProductsBloc>(context)
        .add(GetAllCartProductsEvent(userId: LocalData.data.userId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
      builder: (context, state) {
        if (state is LoadedCartProductsState) {
          totalProductsNum = state.totalProductsNum;
          totalPackagesNum = state.totalPackagesNum;
        }
        return totalProductsNum + totalPackagesNum > 0
            ? Positioned(
                top: 10,
                right: 5,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red,
                  ),
                  child: Center(
                    child: FittedBox(
                      child: Text(
                        '${totalProductsNum + totalPackagesNum}',
                        style: AppThemes.textStyle_17,
                      ),
                    ),
                  ),
                ),
              )
            : const SizedBox();
      },
    );
  }
}
