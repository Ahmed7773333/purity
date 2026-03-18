import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/search_field.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';
import 'package:purity/presentation/mobile/search/search_page.dart';
import 'package:purity/blocs/exports_blocs.dart';

class PrimaryAppBar extends StatelessWidget {
  const PrimaryAppBar({
    Key? key,
    this.title = '',
    this.showcaseKey,
  }) : super(key: key);
  final String title;

  final GlobalKey? showcaseKey;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: true,
      elevation: 3,
      backgroundColor: Colors.white,
      // title: Text(title, style: AppThemes.textStyle_7),
      leading: IconButton(
        splashRadius: 25,
        icon: const Icon(
          Icons.menu,
          color: AppColors.primaryColor,
          size: 30,
        ),
        tooltip: 'القائمة',
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
      ),
      actions: [
        InkWell(
          onTap: () {
            AppRoutes.jumpTo(context, const SearchPage());
          },
          child: Search(
            width: context.width - 170,
            enabled: false,
          ),
        ),
        const SizedBox(width: 20),
        showcaseKey != null
            ? Showcase(
                keyy: showcaseKey!,
                description:
                    "من هنا يمكنك متابعة رصيدك في التطبيق الناتج من عمليات تبديل الزيت والمخلافات",
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/Icon ionic-ios-wallet.png',
                      width: 25,
                    ),
                    const SizedBox(width: 2),
                    const WalletMoney(),
                  ],
                ))
            : Row(
                children: [
                  Image.asset(
                    'assets/images/Icon ionic-ios-wallet.png',
                    width: 25,
                  ),
                  const SizedBox(width: 2),
                  const WalletMoney(),
                ],
              ),
      ],
    );
  }
}

class WalletMoney extends StatefulWidget {
  const WalletMoney({
    Key? key,
  }) : super(key: key);

  @override
  State<WalletMoney> createState() => _WalletMoneyState();
}

class _WalletMoneyState extends State<WalletMoney> {
  @override
  void initState() {
    BlocProvider.of<GetDataBloc>(context)
        .add(GetAllDataEvent(token: LocalData.data.getUserToken));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Row(
          children: [
            BlocBuilder<GetDataBloc, GetDataState>(
              builder: (context, dtatState) {
                return Text(
                  '${LocalData.data.getUser.money} ج.م',
                  // '${LocalData.data.getUser.money ~/ 1} ج.م',
                  style: AppThemes.textStyle_15,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
