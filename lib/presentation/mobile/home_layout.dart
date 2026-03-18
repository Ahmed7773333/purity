import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:purity/core/entities_models/bottom_appbar_item/bottom_appbar_item.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/widgets/mobile/num_cart_items.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';
import 'package:purity/core/utilities/showcase_keys.dart';
import 'package:purity/presentation/mobile/account/account_page.dart';
import 'package:purity/presentation/mobile/cart/cart_page.dart';
import 'package:purity/presentation/mobile/exchange/exchange_page.dart';
import 'package:purity/presentation/mobile/home/home_page.dart';
import 'package:purity/presentation/mobile/packages/packages_page.dart';

class HomeLayout extends StatefulWidget {
  final int initialIndex;
  const HomeLayout({super.key, this.initialIndex = 0});

  @override
  State<HomeLayout> createState() => HomeLayoutState();
}

class HomeLayoutState extends State<HomeLayout> {
  static HomeLayoutState? current;

  @override
  void initState() {
    _currentIndex = widget.initialIndex;
    current = this;
    super.initState();

    // Start showcase from HomeLayout for correct context
    if (LocalData.data.getShowCase("cacheShowCaseHome") == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Add a delay to ensure the UI is fully laid out before starting the showcase
        // This fixes the issue where highlight positions are incorrect on the first run
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            ShowCaseWidget.of(context).startShowCase(ShowcaseKeys.homePageKeys);
          }
        });
      });
      LocalData.data.cacheShowCase("cacheShowCaseHome");
    }
  }

  @override
  void dispose() {
    current = null;
    super.dispose();
  }

  late int _currentIndex;

  List<Widget> get _pages => const [
        HomePage(),
        PackagesPage(),
        ExchangePage(),
        CartPage(),
        AccountPage(),
      ];

  void changeTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onItemTapped,
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        indicatorColor: Colors.transparent,
        labelTextStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            );
          }
          return const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          );
        }),
      ),
      child: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        backgroundColor: Colors.white,
        elevation: 10,
        surfaceTintColor: Colors.white,
        destinations: List.generate(bottomBarItems.length, (index) {
          final item = bottomBarItems[index];
          final isSelected = selectedIndex == index;

          Widget iconWidget = SvgPicture.asset(
            item.icon,
            color: index == 2
                ? AppColors.yellowColor
                : isSelected
                    ? AppColors.primaryColor
                    : Colors.grey,
            height: 28,
            width: 28,
          );

          // Exchange Tab Showcase
          if (index == 2) {
            iconWidget = Showcase(
              keyy: ShowcaseKeys.exchangeTabKey,
              description: 'من هنا يمكنك تبديل الزيت والمخلفات',
              child: iconWidget,
            );
          }

          // Cart Badge logic
          if (index == 3) {
            iconWidget = Stack(
              clipBehavior: Clip.none,
              children: [
                iconWidget,
                const NumOfCartItems(isCart: false),
              ],
            );
          }

          return NavigationDestination(
            icon: iconWidget,
            label: item.label,
            selectedIcon: iconWidget,
          );
        }),
      ),
    );
  }
}
