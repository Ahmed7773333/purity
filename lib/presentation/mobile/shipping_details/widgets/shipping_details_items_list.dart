// ignore_for_file: use_build_context_synchronously

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:purity/core/helper/extensions/validations.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/helper/functions/show_date_picker.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/core/widgets/mobile/second_text_field.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/zone/zone_bloc.dart';
import 'package:purity/blocs/add_address_bloc/add_address_bloc.dart';
import 'package:purity/core/entities_models/zone/zone_model.dart';
import 'package:purity/core/entities_models/user/user_address.dart';
import 'package:purity/presentation/mobile/order_details/order_details_page.dart';
import 'dart:convert';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/presentation/mobile/shipping_details/widgets/label_chip.dart';

class ShippingDetailsItemsList extends StatefulWidget {
  const ShippingDetailsItemsList({
    Key? key,
  }) : super(key: key);

  @override
  State<ShippingDetailsItemsList> createState() =>
      _ShippingDetailsItemsListState();
}

class _ShippingDetailsItemsListState extends State<ShippingDetailsItemsList> {
  bool isLocated = false;
  final formKey = GlobalKey<FormState>();
  TextEditingController phoneController = TextEditingController()
    ..text = LocalData.data.getOrderPhone ?? '';
  TextEditingController cityController = TextEditingController()
    ..text = LocalData.data.getOrderCity;
  TextEditingController addressController = TextEditingController()
    ..text = LocalData.data.getOrderAddress;
  TextEditingController locationController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  ZoneModel? selectedZone;
  AreaModel? selectedArea;
  DateTime? selectedDate;

  Future<bool> handleLocationPermission(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      showSnackbar(context, 'لم يتم السماح للوصول للموقع', false);
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        showSnackbar(context, 'لم يتم السماح للوصول للموقع', false);
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      showSnackbar(context, 'لم يتم السماح للوصول للموقع', false);
      return false;
    }
    return true;
  }

  Future<void> getCurrentPosition(BuildContext context) async {
    final hasPermission = await handleLocationPermission(context);
    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      setState(() {
        locationController.text = '${position.latitude},${position.longitude}';
        isLocated = true;
      });
    }).catchError((e) {
      debugPrint(e);
    });
  }

  GlobalKey k12 = GlobalKey();

  @override
  void initState() {
    if (LocalData.data.getShowCase("cacheShowCaseOrder") == null) {
      WidgetsBinding.instance.addPostFrameCallback(
          (_) => ShowCaseWidget.of(context).startShowCase([k12]));
      LocalData.data.cacheShowCase("cacheShowCaseOrder");
    }

    super.initState();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatepicker(context);
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
                // margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.sheetColor,
                  borderRadius: BorderRadius.circular(25),
                  // border: Border.all(color: AppColors.blackColor),
                ),
                child: Text('بيانات التوصيل',
                    style: AppThemes.textStyle_16
                        .copyWith(color: AppColors.blackColor, fontSize: 18)),
              ),
            ),
            const SizedBox(height: 5),
            Showcase(
              keyy: k12,
              description:
                  "عند الضغط هنا سيتم اضافه موقعك الجغرافي داخل ثفاصيل الطلب",
              child: Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                child: InkWell(
                  onTap: () async {
                    await getCurrentPosition(context);
                  },
                  child: Row(
                    children: [
                      const SizedBox(width: 15),
                      isLocated
                          ? const Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primaryColor,
                            )
                          : const Icon(
                              Icons.location_searching_rounded,
                              color: AppColors.primaryColor,
                            ),
                      const SizedBox(width: 15),
                      isLocated
                          ? Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                'تم الحصول على الموقع',
                                style: AppThemes.textStyle_4(18),
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 5),
                                Text(
                                  'الحصول على موقعي الحالي',
                                  style: AppThemes.textStyle_4(18),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'يجب السماح للتطبيق بالحصول علي الموقع\nلسهولة الوصول إليك',
                                  style: AppThemes.textStyle_2(14),
                                ),
                                const SizedBox(height: 5),
                              ],
                            )
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            const LabelChip(label: 'المدينة'),
            BlocBuilder<ZoneBloc, ZoneState>(
              builder: (context, state) {
                if (state is LoadingZonesState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is LoadedZonesState) {
                  return Card(
                    elevation: 3,
                    color: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: DropdownButtonFormField<ZoneModel>(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 10),
                      ),
                      value: selectedZone,
                      hint: Text(AppStrings.city,
                          style: AppThemes.textStyle_1(20).copyWith(
                              fontWeight: FontWeight.w400,
                              color: Colors.grey[600])),
                      items: state.zones.map((ZoneModel zone) {
                        return DropdownMenuItem<ZoneModel>(
                          value: zone,
                          child: Text(zone.name ?? '',
                              style: AppThemes.textStyle_16
                                  .copyWith(fontSize: 18)),
                        );
                      }).toList(),
                      onChanged: (ZoneModel? newValue) {
                        setState(() {
                          selectedZone = newValue;
                          selectedArea = null; // Reset area when zone changes
                          cityController.text = newValue?.name ?? '';
                        });
                      },
                      validator: (value) =>
                          value == null ? AppStrings.emptyValidate : null,
                    ),
                  );
                } else if (state is ErrorZonesState) {
                  return Text('Error loading zones: ${state.message}');
                }
                return const SizedBox();
              },
            ),
            if (selectedZone != null &&
                selectedZone!.area != null &&
                selectedZone!.area!.isNotEmpty) ...[
              const SizedBox(height: 5),
              const LabelChip(label: 'المنطقة'),
              Card(
                elevation: 3,
                color: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                child: DropdownButtonFormField<AreaModel>(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                  value: selectedArea,
                  hint: Text('اختر المنطقة',
                      style: AppThemes.textStyle_1(20).copyWith(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[600])),
                  items: selectedZone!.area!.map((AreaModel area) {
                    return DropdownMenuItem<AreaModel>(
                      value: area,
                      child: Text(area.name ?? '',
                          style: AppThemes.textStyle_16.copyWith(fontSize: 18)),
                    );
                  }).toList(),
                  onChanged: (AreaModel? newValue) {
                    setState(() {
                      selectedArea = newValue;
                    });
                  },
                  validator: (value) =>
                      value == null ? AppStrings.emptyValidate : null,
                ),
              ),
            ],
            const SizedBox(height: 5),
            const LabelChip(label: 'العنوان'),
            SecondTextField(
              controller: addressController,
              hintText: AppStrings.address,
              validator: (value) {
                return value!.isNotEmptyField()
                    ? null
                    : AppStrings.emptyValidate;
              },
            ),
            const SizedBox(height: 5),
            const LabelChip(label: 'تاريخ التوصيل'),
            SecondTextField(
              controller: dateController,
              hintText: 'اختر تاريخ التوصيل',
              readOnly: true,
              onTap: () {
                _selectDate(context);
              },
              validator: (value) {
                return value!.isNotEmptyField()
                    ? null
                    : AppStrings.emptyValidate;
              },
              suffixIcon: IconButton(
                onPressed: () {
                  _selectDate(context);
                },
                icon: const Icon(
                  Icons.date_range,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const LabelChip(label: 'رقم الموبايل'),
            SecondTextField(
              controller: phoneController,
              hintText: AppStrings.phoneNumber,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                LengthLimitingTextInputFormatter(11),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppStrings.enterPhoneNumber;
                }
                return value.isValidPhone() ? null : AppStrings.phoneValidate;
              },
              onChanged: (value) {},
              onTap: () {
                phoneController.value = TextEditingValue(
                  text: phoneController.text,
                  selection: TextSelection.collapsed(
                      offset: phoneController.text.length),
                );
              },
            ),
            const SizedBox(height: 30),
            Center(
              child: BlocConsumer<AddAddressBloc, AddAddressState>(
                listener: (context, state) async {
                  if (state is SuccessAddAddressState) {
                    // Manually update local user cache with the new addresses
                    final currentUser = LocalData.data.getUser;
                    final currentAddresses = currentUser.address ?? [];
                    final newAddress = UserAddress(
                      city: selectedZone?.name,
                      zoneId: selectedZone?.id,
                      area: selectedArea?.name,
                      areaId: selectedArea?.id,
                      shoppingPrice: selectedArea?.shoppingPrice,
                      address: addressController.text.trim(),
                      location: locationController.text.trim(),
                      phone: '+2${phoneController.text.trim()}',
                      date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
                    );
                    final updatedAddresses = [...currentAddresses, newAddress];

                    // Rebuild user JSON and cache it
                    final userJson = LocalData.data.userJson;
                    final userMap =
                        json.decode(userJson) as Map<String, dynamic>;
                    userMap['address'] = json.encode(
                        updatedAddresses.map((e) => e.toJson()).toList());
                    await LocalData.data.cacheUser(json.encode(userMap));

                    showSnackbar(context, 'تم اضافة العنوان بنجاح', true);

                    if (selectedDate != null) {
                      AppRoutes.goTo(
                        context,
                        OrderDetailsPage(
                          phone: newAddress.phone ?? '',
                          city: newAddress.city ?? '',
                          address: newAddress.address ?? '',
                          location: newAddress.location ?? '',
                          date: DateFormat('yyyy-MM-dd').format(selectedDate!),
                          shippingPrice: double.tryParse(
                                  newAddress.shoppingPrice ?? '0') ??
                              0,
                          zoneId: newAddress.zoneId ?? '',
                          areaId: newAddress.areaId ?? '',
                        ),
                      );
                    } else {
                      Navigator.pop(context);
                    }
                  } else if (state is ErrorAddAddressState) {
                    showSnackbar(context, state.message, false);
                  }
                },
                builder: (context, state) {
                  if (state is LoadingAddAddressState) {
                    return const CircularProgressIndicator();
                  }
                  return PrimaryButton(
                    text:
                        'متابعة', // Changed from 'اضافة العنوان' to reflect flow
                    style: AppThemes.textStyle_1(18)
                        .copyWith(color: Colors.white, letterSpacing: 1),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        final newAddressMap = {
                          "city": selectedZone?.name,
                          "zone_id": selectedZone?.id,
                          "area": selectedArea?.name,
                          "area_id": selectedArea?.id,
                          "shopping_price": selectedArea?.shoppingPrice,
                          "address": addressController.text.trim(),
                          "location": locationController.text.trim(),
                          "phone": '+2${phoneController.text.trim()}',
                          "date":
                              DateFormat('yyyy-MM-dd').format(DateTime.now()),
                        };

                        final currentAddresses =
                            LocalData.data.getUser.address ?? [];
                        final List<Map<String, dynamic>> allAddressesJson =
                            currentAddresses.map((e) => e.toJson()).toList();
                        allAddressesJson.add(newAddressMap);

                        final addressJson = json.encode(allAddressesJson);

                        BlocProvider.of<AddAddressBloc>(context).add(
                          AddNewAddressEvent(
                            userId: LocalData.data.userId,
                            addressJson: addressJson,
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
