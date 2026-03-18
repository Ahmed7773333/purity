import 'package:flutter/material.dart';
import 'package:purity/core/entities_models/package/package.dart';
import 'package:purity/presentation/mobile/packages/widgets/package_item.dart';

class PackagesList extends StatelessWidget {
  const PackagesList({
    Key? key,
    required this.packages,
  }) : super(key: key);
  final List<Package> packages;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(packages.length, (index) =>
            PackageItem(package: packages[index]))
      ],
    );
  }
}
