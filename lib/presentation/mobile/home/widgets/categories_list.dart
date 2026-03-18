import 'package:flutter/material.dart';

import 'package:purity/core/entities_models/category/category.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/home/widgets/category_card.dart';
import 'package:purity/presentation/mobile/home/widgets/product_item.dart';

class CategoriesList extends StatelessWidget {
  final List<Category> categories;
  final int selectedCategory;
  final LoadedState state;
  const CategoriesList({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.state,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CategoryItem(
                  category: categories[index],
                  isSelected: selectedCategory == index,
                  index: index,
                  state: state,
                ),
              ],
            ),
            const SizedBox(height: 10),
            GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 150,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.8),
                itemCount: categories[index].subCategories.length,
                itemBuilder: (c, i) {
                  return CategoryCard(
                    subCategory: categories[index].subCategories[i],
                  );
                }),
            if (index == 0 && state.featureProducts.isNotEmpty) ...[
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Card(
                      color: const Color(0xFFFFD700), // Golden color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        child: Center(
                          child: Text(
                            "المنتجات الاكثر طلبا",
                            style: AppThemes.textStyle_24.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // const SizedBox(height: 10),
              SizedBox(
                height: 280, // Adjust height as needed for ProductItem
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.featureProducts.length,
                  itemBuilder: (context, i) {
                    return SizedBox(
                      width: 180, // Adjust width
                      child: ProductItem(product: state.featureProducts[i]),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return const SizedBox(
                      width: 15,
                    );
                  },
                ),
              ),
            ],
          ],
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const SizedBox(
          height: 4,
        );
      },
    );
  }
}

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    Key? key,
    required this.category,
    required this.isSelected,
    required this.index,
    required this.state,
  }) : super(key: key);

  final Category category;
  final bool isSelected;
  final int index;
  final LoadedState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        color: AppColors.sheetColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Center(
            child: Text(
              category.name,
              style: AppThemes.textStyle_24.copyWith(
                color: Colors.black54,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
