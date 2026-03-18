import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/get_category_products_bloc/get_category_products_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/presentation/mobile/home/widgets/product_item.dart';
import 'package:purity/injections_init.dart' as injections;

class CategoryProductsPage extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const CategoryProductsPage({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<GetCategoryProductsBloc>()
        ..add(GetCategoryProductsDataEvent(categoryId: categoryId)),
      child: Scaffold(
        // backgroundColor: AppColors.backgroungColor,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(title: Text(categoryName)),
            BlocBuilder<GetCategoryProductsBloc, GetCategoryProductsState>(
              builder: (context, state) {
                if (state is LoadedCategoryProductsState) {
                  if (state.products.isEmpty) {
                    return const SliverFillRemaining(
                      child: Center(
                        child: Text(
                          'لا يوجد منتجات في هذا القسم',
                          style: AppThemes.textStyle_16,
                        ),
                      ),
                    );
                  }
                  return SliverPadding(
                    padding: const EdgeInsets.all(10),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          return ProductItem(product: state.products[index]);
                        },
                        childCount: state.products.length,
                      ),
                    ),
                  );
                } else if (state is LoadingCategoryProductsState) {
                  return const SliverFillRemaining(
                    child: Center(child: LoadingWidget()),
                  );
                } else if (state is ErrorCategoryProductsState) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Text(
                        state.message,
                        style: AppThemes.textStyle_16,
                      ),
                    ),
                  );
                }
                return const SliverToBoxAdapter(child: SizedBox());
              },
            ),
          ],
        ),
      ),
    );
  }
}
