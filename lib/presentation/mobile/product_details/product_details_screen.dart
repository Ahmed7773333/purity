import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_appbar.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/presentation/mobile/home_layout.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({Key? key, required this.product})
      : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    double price = widget.product.price.toPrecision(2);
    double dicountPrice =
        (widget.product.price * (1 - widget.product.discount / 100))
            .toPrecision(2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          PrimaryAppBar(title: widget.product.name),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 300,
                    width: context.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: widget.product.image,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.product.name,
                    style: AppThemes.textStyle_1(20),
                  ),
                  const SizedBox(height: 10),
                  widget.product.discount > 0
                      ? Row(
                          children: [
                            Text(
                              '$dicountPrice ${AppStrings.coin}',
                              style: AppThemes.textStyle_1(22).copyWith(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '$price ${AppStrings.coin}',
                              style: AppThemes.textStyle_8.copyWith(
                                decoration: TextDecoration.lineThrough,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        )
                      : Text(
                          '$price ${AppStrings.coin}',
                          style: AppThemes.textStyle_1(22).copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  const SizedBox(height: 20),
                  Text(
                    "الوصف",
                    style: AppThemes.textStyle_1(18),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.product.description,
                    style: AppThemes.textStyle_3(14).copyWith(
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: BlocConsumer<GetCartProductsBloc,
                            GetCartProductsState>(
                          listener: (context, state) {
                            if (state is AddedProductToCartState) {
                              if (state.productId == widget.product.id) {
                                showSnackbar(
                                    context, 'تم إضافة المنتج إلى السلة', true);
                              }
                            }
                          },
                          builder: (context, state) {
                            if (state is LoadingAddProductToCartState &&
                                state.productId == widget.product.id) {
                              return const Center(
                                child: LoadingWidget(isSmall: true),
                              );
                            }
                            return PrimaryButton(
                              text: 'إضافة للسلة',
                              onPressed: () {
                                BlocProvider.of<GetCartProductsBloc>(context)
                                    .add(
                                  AddToCartEvent(
                                    userId: LocalData.data.userId,
                                    productId: widget.product.id,
                                    productNum: 1,
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: PrimaryButton(
                          text: 'الذهاب للسلة',
                          color: Colors.amber,
                          style: AppThemes.textStyle_10
                              .copyWith(color: Colors.black),
                          onPressed: () {
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                            HomeLayoutState.current?.changeTab(3);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
