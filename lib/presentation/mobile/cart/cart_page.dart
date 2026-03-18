import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_appbar.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/core/widgets/mobile/primary_drawer.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/cart/widgets/packages_cart_list.dart';
import 'package:purity/presentation/mobile/cart/widgets/products_cart_list.dart';
import 'package:purity/presentation/mobile/cart/widgets/total_price_in_cart.dart';
import 'package:purity/presentation/mobile/addresses/addresses_list_page.dart';

import 'widgets/gift_product.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  Future<void> refresh(BuildContext context) async {
    BlocProvider.of<GetCartProductsBloc>(context)
        .add(GetAllCartProductsEvent(userId: LocalData.data.userId));
  }

  List<Cart> products = [];
  List<PackagesCart> packages = [];
  int totalProductsNum = 0;
  int totalPackagesNum = 0;
  double totalExchange = 0;
  double totalProductsPrice = 0;
  double totalPackagesPrice = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.backgroungColor_2,
      drawer: const PrimaryDrawer(activePage: AppStrings.cart),
      body: DoubleBackToCloseApp(
        snackBar: closeSnackBar(),
        child: RefreshIndicator(
          edgeOffset: 80,
          onRefresh: () async {
            final bloc = BlocProvider.of<GetCartProductsBloc>(context);
            bloc.add(GetAllCartProductsEvent(userId: LocalData.data.userId));
            await bloc.stream.firstWhere((state) =>
                state is LoadedCartProductsState ||
                state is ErrorCartProductsState);
          },
          child: CustomScrollView(
            slivers: [
              const PrimaryAppBar(title: AppStrings.cart),
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    // List Of Cart
                    BlocBuilder<GetCartProductsBloc, GetCartProductsState>(
                      builder: (context, state) {
                        if (state is LoadedCartProductsState) {
                          products = state.cartProducts;
                          packages = state.cartPackages;
                          totalProductsNum = state.totalProductsNum;
                          totalPackagesNum = state.totalPackagesNum;
                          totalPackagesPrice = state.totalPackagesPrice;
                          totalProductsPrice = state.totalProductsPrice;
                        } else if (state is LoadingCartProductsState) {
                          return const LoadingWidget();
                        }
                        return totalProductsNum + totalPackagesNum > 0
                            ? Column(
                                children: [
                                  totalProductsNum > 0 &&
                                          products
                                              .where((element) =>
                                                  element.isGift == "0")
                                              .toList()
                                              .isNotEmpty
                                      ? ProductsCartList(
                                          products: products
                                              .where((element) =>
                                                  element.isGift == "0")
                                              .toList())
                                      : const SizedBox(),
                                  totalPackagesNum > 0
                                      ? PackagesCartList(packages: packages)
                                      : const SizedBox(),
                                  totalProductsNum > 0 &&
                                          products
                                              .where((element) =>
                                                  element.isGift == "1")
                                              .toList()
                                              .isNotEmpty
                                      ? GiftProductsCartList(
                                          products: products
                                              .where((element) =>
                                                  element.isGift == "1")
                                              .toList())
                                      : const SizedBox(),
                                  const TotalPriceInCart(),
                                  const SizedBox(height: 20),
                                  BlocProvider(
                                    create: (context) => GetExchangesBloc(
                                        getAllExchanges: injections.inj())
                                      ..add(GetAllExchangesEvent(
                                          userId: LocalData.data.userId)),
                                    child: BlocBuilder<GetExchangesBloc,
                                        GetExchangesState>(
                                      builder: (context, state) {
                                        if (state is LoadingExchangesState) {
                                          return const LoadingWidget(
                                            isSmall: true,
                                          );
                                        }
                                        if (state is LoadedExchangesState) {
                                          for (var exchange
                                              in state.exchanges) {
                                            if (exchange.done == 0) {
                                              totalExchange += exchange.price;
                                            }
                                          }
                                        }
                                        return PrimaryButton(
                                          text: AppStrings.continueToPay,
                                          onPressed: () {
                                            if (LocalData.data.marketShopping ==
                                                "0") {
                                              if (totalExchange == 0) {
                                                showSnackbar(
                                                    context,
                                                    "يجب ان يحتوي الطلب علي طلب تبديل زيت\nاطلب تبديل زيت او مخلفات اولا ",
                                                    false);
                                              } else {
                                                AppRoutes.jumpTo(context,
                                                    const AddressesListPage());
                                              }
                                            } else {
                                              if ((totalProductsPrice +
                                                      totalPackagesPrice) ==
                                                  0) {
                                                if (totalExchange == 0) {
                                                  showSnackbar(
                                                      context,
                                                      "يجب ان يحتوي الطلب علي طلب تبديل زيت\nاطلب تبديل زيت او مخلفات اولا ",
                                                      false);
                                                } else {
                                                  AppRoutes.jumpTo(context,
                                                      const AddressesListPage());
                                                }
                                              } else {
                                                AppRoutes.jumpTo(context,
                                                    const AddressesListPage());
                                              }
                                            }
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                ],
                              )
                            : Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 50,
                                ),
                                child: Text(
                                  AppStrings.noProductsInCart,
                                  textAlign: TextAlign.center,
                                  style: AppThemes.textStyle_1(20),
                                ),
                              );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
