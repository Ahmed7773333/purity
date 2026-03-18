import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/order_details/widgets/order_details_items_list.dart';

class OrderDetailsPage extends StatelessWidget {
  final String phone;
  final String city;
  final String address;
  final String location;
  final String date;
  final double shippingPrice;
  final String zoneId;
  final String areaId;

  const OrderDetailsPage({
    super.key,
    required this.phone,
    required this.city,
    required this.address,
    required this.location,
    required this.date,
    required this.shippingPrice,
    required this.zoneId,
    required this.areaId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<AddOrderBloc>(),
      child: BlocProvider(
        create: (context) => injections.inj<GetExchangesBloc>()
          ..add(GetAllExchangesEvent(userId: LocalData.data.userId)),
        child: Scaffold(
          // backgroundColor: AppColors.backgroungColor_2,
          // drawer: const PrimaryDrawer(),
          body: CustomScrollView(
            slivers: [
              // const PrimaryAppBar(),
              const SliverAppBar(
                title: Text(
                  'تفاصيل الطلب',
                  style: TextStyle(color: Colors.white),
                ),
                backgroundColor: AppColors.primaryColor,
                iconTheme: IconThemeData(color: Colors.white),
              ),
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    OrderDetailsItemsList(
                      phone: phone,
                      city: city,
                      address: address,
                      location: location,
                      date: date,
                      shippingPrice: shippingPrice,
                      zoneId: zoneId,
                      areaId: areaId,
                    ),
                  ],
                ),
              ),
            ],
          ),
          // bottomNavigationBar:  PrimaryBottomAppBar(activeIndex: 5),
        ),
      ),
    );
  }
}
