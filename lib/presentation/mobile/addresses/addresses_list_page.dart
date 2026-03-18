import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';

import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/presentation/mobile/order_details/order_details_page.dart';
import 'package:purity/presentation/mobile/shipping_details/shipping_details_page.dart';
import 'package:purity/presentation/mobile/addresses/widgets/address_item_widget.dart';
import 'package:intl/intl.dart';
import 'package:purity/core/helper/functions/show_date_picker.dart';

class AddressesListPage extends StatefulWidget {
  const AddressesListPage({super.key});

  @override
  State<AddressesListPage> createState() => _AddressesListPageState();
}

class _AddressesListPageState extends State<AddressesListPage> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    // If local data user addresses is null, we should ideally fetch or it might be empty
    final addresses = LocalData.data.getUser.address ?? [];
    return Scaffold(
      // backgroundColor: AppColors.backgroungColor_2,
      body: CustomScrollView(
        slivers: [
          // const PrimaryAppBar(title: 'العناوين'),
          SliverAppBar(
            backgroundColor: AppColors.primaryColor,
            title: const Text(
              'العناوين',
              style: TextStyle(color: Colors.white),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () async {
                        await AppRoutes.jumpTo(context,
                            const ShippingDetailsPage()); // Navigate to Add Address
                        setState(() {});
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('اضافه'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                if (addresses.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: Text(
                        'لا يوجد عناوين مسجلة',
                        style: AppThemes.textStyle_1(16),
                      ),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: addresses.length,
                    separatorBuilder: (c, i) => const SizedBox(height: 15),
                    itemBuilder: (context, index) {
                      return AddressItemWidget(
                        address: addresses[index],
                        isSelected: selectedIndex == index,
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                      );
                    },
                  ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: addresses.isNotEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: PrimaryButton(
                text: 'متابعة',
                onPressed: selectedIndex == -1
                    ? null
                    : () {
                        showDatepicker(context).then((date) {
                          if (date != null) {
                            AppRoutes.goTo(
                              context,
                              OrderDetailsPage(
                                phone: addresses[selectedIndex].phone ?? '',
                                city: addresses[selectedIndex].city ?? '',
                                address: addresses[selectedIndex].address ?? '',
                                location:
                                    addresses[selectedIndex].location ?? '',
                                date: DateFormat('yyyy-MM-dd').format(date),
                                shippingPrice: double.tryParse(
                                        addresses[selectedIndex]
                                                .shoppingPrice ??
                                            '0') ??
                                    0,
                                zoneId: addresses[selectedIndex].zoneId ?? '',
                                areaId: addresses[selectedIndex].areaId ?? '',
                              ),
                            );
                          }
                        });
                      },
              ),
            )
          : null,
    );
  }

  // _showDatePicker removed in favor of centralized showDatepicker
}
