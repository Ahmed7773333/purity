import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/showcase_keys.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_appbar.dart';
import 'package:purity/core/widgets/mobile/primary_drawer.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/home/widgets/categories_list.dart';
import 'package:purity/presentation/mobile/home/widgets/contributions_list.dart';
import 'package:purity/presentation/mobile/home/widgets/packages_banner.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> refresh(BuildContext context) async {
    BlocProvider.of<HomeBloc>(context).add(GetEvent());
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<HomeBloc>()..add(GetEvent()),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is LoadingState) {}
          return Scaffold(
              // backgroundColor: AppColors.backgroungColor_2,
              drawer: const PrimaryDrawer(activePage: AppStrings.home),
              body: DoubleBackToCloseApp(
                snackBar: closeSnackBar(),
                child: RefreshIndicator(
                  edgeOffset: 100,
                  onRefresh: () {
                    return refresh(context);
                  },
                  child: CustomScrollView(
                    controller: ScrollController(),
                    slivers: [
                      PrimaryAppBar(
                          title: AppStrings.home,
                          showcaseKey: ShowcaseKeys.walletKey),
                      SliverList(
                        delegate: SliverChildListDelegate(
                          [
                            Column(
                              children: [
                                // Contributions - wrapped with Showcase using central key
                                Showcase(
                                  keyy: ShowcaseKeys.contributionsKey,
                                  description:
                                      "هنا يمكنك متابعة إجمالي مساهماتك في الحفاظ على البيئة من خلال إعادة تدوير الزيت",
                                  child: const ContributionsList(),
                                ),
                                // const SizedBox(height: 5),
                                // Packages Banner - wrapped with Showcase using central key
                                Showcase(
                                  keyy: ShowcaseKeys.bannerKey,
                                  description:
                                      "هنا يمكنك الاطلاع على أحدث العروض والباقات المتاحة",
                                  child: const PackagesBanner(),
                                ),
                                // List Of Products
                                // const SizedBox(height: 5),
                                BlocBuilder<HomeBloc, HomeState>(
                                  builder: (context, state) {
                                    if (state is LoadedState) {
                                      List<Product> products = state.products;
                                      if (state.selectedCategory != 0) {
                                        products = products
                                            .where((p) =>
                                                p.categoryId ==
                                                state
                                                    .categories[
                                                        state.selectedCategory]
                                                    .id)
                                            .toList();
                                      }
                                      return CategoriesList(
                                        categories: state.categories,
                                        selectedCategory:
                                            state.selectedCategory,
                                        state: state,
                                      );
                                    } else {
                                      return const LoadingWidget();
                                    }
                                  },
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ));
        },
      ),
    );
  }
}
