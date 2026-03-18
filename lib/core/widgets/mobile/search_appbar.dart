
import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/widgets/mobile/search_field.dart';

class SearchAppBar extends StatelessWidget {
  const SearchAppBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    return SliverAppBar(
      pinned: true,
      floating: true,
      elevation: 3,
      backgroundColor: Colors.white,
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
        SearchField(
          controller: controller,
        ),
        const SizedBox(width: 20),
      ],
    );
  }
}
