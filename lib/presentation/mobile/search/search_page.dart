import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_drawer.dart';
import 'package:purity/core/widgets/mobile/search_appbar.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/home/widgets/products_list.dart';
import 'package:purity/blocs/exports_blocs.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<SearchBloc>(),
      child: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          return Scaffold(
            // backgroundColor: AppColors.backgroungColor_2,
            drawer: const PrimaryDrawer(),
            body: CustomScrollView(
              slivers: [
                const SearchAppBar(),
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      Column(
                        children: [
                          // List Of Products
                          BlocBuilder<SearchBloc, SearchState>(
                            builder: (context, state) {
                              if (state is SearchLoaded) {
                                if (state.products.isNotEmpty) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 15,
                                          left: 15,
                                          top: 15,
                                        ),
                                        child: Text(
                                          AppStrings.searchFor + state.keywords,
                                          textAlign: TextAlign.start,
                                          style: AppThemes.textStyle_1(16),
                                        ),
                                      ),
                                      ProductsList(products: state.products),
                                    ],
                                  );
                                }
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 30,
                                    vertical: 50,
                                  ),
                                  child: Text(
                                    AppStrings.noResultFound,
                                    textAlign: TextAlign.center,
                                    style: AppThemes.textStyle_1(20),
                                  ),
                                );
                              } else if (state is SearchLoading) {
                                return const LoadingWidget();
                              } else if (state is ErrorSearchState) {
                                Future.delayed(
                                  Duration.zero,
                                  () async => showSnackbar(
                                      context, state.message, false),
                                );
                              } else {
                                return const SizedBox();
                              }
                              return const SizedBox();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // bottomNavigationBar:  PrimaryBottomAppBar(activeIndex: 0),
          );
        },
      ),
    );
  }
}
