import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_drawer.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/packages/widgets/packages_list.dart';

class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

  Future<void> refresh(BuildContext context) async {
    BlocProvider.of<GetPackagesBloc>(context).add(GetAllPackagesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          injections.inj<GetPackagesBloc>()..add(GetAllPackagesEvent()),
      child: BlocBuilder<GetPackagesBloc, GetPackagesState>(
        builder: (context, state) {
          if (state is LoadingGetPackagesState) {}
          return Scaffold(
              // backgroundColor: AppColors.backgroungColor_2,
              drawer: const PrimaryDrawer(activePage: AppStrings.packages),
              body: DoubleBackToCloseApp(
                snackBar: closeSnackBar(),
                child: RefreshIndicator(
                  edgeOffset: 80,
                  onRefresh: () {
                    return refresh(context);
                  },
                  child: CustomScrollView(
                    slivers: [
                      SliverList(
                        delegate: SliverChildListDelegate(
                          [
                            Column(
                              children: [
                                SafeArea(
                                  child: Container(
                                    height: 40,
                                    width: context.width,
                                    color: AppColors.primaryColor,
                                    child: const Center(
                                      child: Text(
                                        AppStrings.drawertitle,
                                        style: AppThemes.textStyle_9,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                  ),
                                  child: Column(
                                    children: [
                                      // List Of Packages
                                      BlocBuilder<GetPackagesBloc,
                                          GetPackagesState>(
                                        builder: (context, state) {
                                          if (state is LoadedGetPackagesState) {
                                            return PackagesList(
                                              packages: state.packages,
                                            );
                                          } else {
                                            return const LoadingWidget();
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                )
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
