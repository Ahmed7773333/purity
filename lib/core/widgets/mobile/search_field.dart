import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/blocs/exports_blocs.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    Key? key,
    required this.controller,
    this.onTap,
  }) : super(key: key);
  final TextEditingController controller;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    var focusNode = FocusNode();
    focusNode.requestFocus();
    return Search(
      width: context.width - 100,
      controller: controller,
      focusNode: focusNode,
      onTap: () {
        controller.value = TextEditingValue(
          text: controller.text,
          selection: TextSelection.collapsed(offset: controller.text.length),
        );
      },
      onFieldSubmitted: (value) {
        BlocProvider.of<SearchBloc>(context)
            .add(CreateSearchEvent(keywords: value.trim()));
      },
      onSuffixPressed: () {
        BlocProvider.of<SearchBloc>(context)
            .add(CreateSearchEvent(keywords: controller.text.trim()));
      },
    );
  }
}

class Search extends StatelessWidget {
  const Search({
    Key? key,
    this.controller,
    this.onTap,
    this.onFieldSubmitted,
    this.onSuffixPressed,
    this.width,
    this.focusNode,
    this.enabled = true,
  }) : super(key: key);
  final TextEditingController? controller;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onSuffixPressed;
  final double? width;
  final FocusNode? focusNode;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width,
        height: 40,
        child: TextFormField(
          controller: controller,
          onFieldSubmitted: onFieldSubmitted,
          focusNode: focusNode,
          onTap: onTap,
          enabled: enabled,
          style: AppThemes.textStyle_7.copyWith(color: AppColors.mainFontColor),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 0,
            ),
            suffixIcon: IconButton(
              splashRadius: 25,
              icon: const Icon(
                Icons.search_rounded,
                color: AppColors.primaryColor,
                size: 25,
              ),
              onPressed: onSuffixPressed,
            ),
            hintText: 'البحث في Purity',
            border: AppThemes.searchTextFormBorder,
            enabledBorder: AppThemes.searchTextFormBorder,
            focusedBorder: AppThemes.searchTextFormBorder,
          ),
        ),
      ),
    );
  }
}
