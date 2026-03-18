import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/widgets/mobile/primary_appbar.dart';
import 'package:purity/core/widgets/mobile/primary_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/add_address_bloc/add_address_bloc.dart';
import 'package:purity/blocs/zone/zone_bloc.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/shipping_details/widgets/shipping_details_items_list.dart';

class ShippingDetailsPage extends StatefulWidget {
  const ShippingDetailsPage({super.key});

  static late String phone;
  static late String city;
  static late String address;
  static late String location;
  static late String date;
  static bool isEdit = true;

  @override
  State<ShippingDetailsPage> createState() => _ShippingDetailsPageState();
}

class _ShippingDetailsPageState extends State<ShippingDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              injections.inj<ZoneBloc>()..add(GetAllZonesEvent()),
        ),
        BlocProvider(
          create: (context) => injections.inj<AddAddressBloc>(),
        ),
      ],
      child: Scaffold(
        backgroundColor: const Color(0xfff4f4f4),
        drawer: const PrimaryDrawer(),
        body: CustomScrollView(
          slivers: [
            const PrimaryAppBar(),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  const ShippingDetailsItemsList(),
                ],
              ),
            ),
          ],
        ),
        // bottomNavigationBar:  PrimaryBottomAppBar(activeIndex: 5),
      ),
    );
  }
}
