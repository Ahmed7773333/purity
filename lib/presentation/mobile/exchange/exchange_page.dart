import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/exchange/add_exchange_request.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/exchange/widgets/header_widget.dart';
import 'package:purity/presentation/mobile/exchange/widgets/select_quantity_widget.dart';
import 'package:purity/presentation/mobile/exchange/widgets/pulsing_arrow_widget.dart';
import 'package:purity/presentation/mobile/exchange_done/exchange_done_page.dart';
import 'package:purity/presentation/mobile/order_done/widgets/order_done_item.dart';

import '../../../core/entities_models/oil_package/package_model.dart';

class ExchangePage extends StatefulWidget {
  const ExchangePage({super.key});

  @override
  State<ExchangePage> createState() => _ExchangePageState();
}

class _ExchangePageState extends State<ExchangePage> {
  // TextEditingController nameController = TextEditingController();
  // TextEditingController phoneController = TextEditingController()
  //   ..text = AppStrings.phoneCounteryCode;
  // TextEditingController cityController = TextEditingController();
  // TextEditingController addressController = TextEditingController();
  // TextEditingController locationController = TextEditingController();
  // TextEditingController dateController = TextEditingController();
  TextEditingController quantityController = TextEditingController()
    ..text = '3';
  TextEditingController totalPriceController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  ScrollController controller = ScrollController();

  GlobalKey oilQun = GlobalKey();
  GlobalKey addExchange = GlobalKey();
  GlobalKey showOilPackages = GlobalKey();

  @override
  void initState() {
    if (LocalData.data.getShowCase("cacheShowCaseOil") == null) {
      Future.delayed(const Duration(milliseconds: 200)).then((value) async {
        controller.position.animateTo(controller.position.maxScrollExtent,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
        Future.delayed(const Duration(milliseconds: 200)).then((value) async {
          ShowCaseWidget.of(context)
              .startShowCase([oilQun, addExchange, showOilPackages]);
        });
      });

      LocalData.data.cacheShowCase("cacheShowCaseOil");
    }
    super.initState();
  }

  // ... (location methods commented out)

  bool isClick = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => injections.inj<AddExchangeBloc>(),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Form(
            key: formKey,
            child: StackAuthContainer(
              controller: controller,
              headerHeight: 150,
              bgHeight: context.height,
              titleWidget: Column(
                children: [
                  Container(
                    height: 40,
                    width: 220,
                    color: AppColors.sheetColor,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    child: FittedBox(
                      child: Center(
                        child: Text(
                          AppStrings.choiseQuantity,
                          textAlign: TextAlign.center,
                          style: AppThemes.textStyle_1(20),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    AppStrings.leastIs3,
                    style: AppThemes.textStyle_1(14),
                  ),
                ],
              ),
              headerWidget: const HeaderWidget(),
              floatHeight: 25,
              floatedWidget: BlocBuilder<AddExchangeBloc, AddExchangeState>(
                builder: (context, state) {
                  if (state is LoadingAddExchangeState) {
                    return const LoadingWidget(isSmall: true);
                  } else if (state is ErrorAddExchangeState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, state.message, false);
                    });
                  } else if (state is AddedExchangeState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, 'تم عمل التبديل بنجاح', true);
                      AppRoutes.jumpTo(
                          context,
                          ExchangeDonePage(
                            exchange: state.exchange,
                          ));
                    });
                  } else if (state is FailedAddExchangeState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, 'فشل عمل التبديل', false);
                    });
                  }
                  if (isClick) {
                    return const SizedBox();
                  }
                  return Showcase(
                    keyy: addExchange,
                    description:
                        "بالظغط هنا سيتم اضافه طلب التحويل الكمية اللتي اخترتها الي اموال لتبدا عملية التسوق",
                    child: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: quantityController,
                      builder: (context, value, child) {
                        final quantity = int.tryParse(value.text) ?? 0;
                        final isEnabled = quantity >= 3;

                        return PrimaryButton(
                          text: AppStrings.replaceNow,
                          style: AppThemes.textStyle_10,
                          color: isEnabled
                              ? AppColors.primaryColor
                              : Colors
                                  .grey, // Visual feedback for disabled state
                          onPressed: isEnabled
                              ? () {
                                  if (formKey.currentState!.validate()) {
                                    final AddExchangeRequest exchange =
                                        AddExchangeRequest(
                                      userId: LocalData.data.userId,
                                      quantity: int.parse(
                                          quantityController.text.trim()),
                                      price: double.parse(
                                          totalPriceController.text.trim()),
                                      canQun: 0,
                                      plasticQun: 0,
                                    );
                                    BlocProvider.of<AddExchangeBloc>(context)
                                        .add(CreateExchangeEvent(
                                            exchange: exchange));
                                  }
                                }
                              : null,
                        );
                      },
                    ),
                  );
                },
              ),
              children: [
                if (!isClick)
                  Showcase(
                    keyy: oilQun,
                    description: "من هنا يمكنك تحديد كمية الزيت المراد تبديلها",
                    child: SelectQuantityWidget(
                      quantityController: quantityController,
                      totalPriceController: totalPriceController,
                    ),
                  ),
                // const SizedBox(height: 10),
                // Showcase(
                //   keyy: showOilPackages,
                //   disposeOnTap: true,
                //   description:
                //       "بالضغط علي مربع التحديد سيتم عرض باقات الزيت والمخلفات المميزه",
                //   onToolTipClick: () {
                //     setState(() {
                //       isClick = true;
                //     });
                //   },
                //   onTargetLongPress: () {
                //     setState(() {
                //       isClick = true;
                //     });
                //   },
                //   onTargetDoubleTap: () {
                //     setState(() {
                //       isClick = true;
                //     });
                //   },
                //   onTargetClick: () {
                //     setState(() {
                //       isClick = true;
                //     });
                //   },
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       Column(
                //         children: [
                //           Transform.scale(
                //             scale: 1.2,
                //             child: Switch.adaptive(
                //               value: isClick,
                //               activeColor: Colors.white,
                //               activeTrackColor: AppColors.primaryColor,
                //               inactiveThumbColor: Colors.white,
                //               inactiveTrackColor: Colors.grey.shade200,
                //               trackOutlineColor:
                //                   MaterialStateProperty.resolveWith(
                //                       (states) => Colors.transparent),
                //               onChanged: (value) => onChange(value),
                //             ),
                //           ),
                //           const SizedBox(height: 5),
                //           const PulsingArrowWidget(),
                //         ],
                //       ),
                //       const SizedBox(width: 10),
                //       Expanded(
                //         child: Container(
                //           padding: const EdgeInsets.symmetric(
                //               vertical: 15, horizontal: 10),
                //           decoration: BoxDecoration(
                //             color: Colors.white,
                //             borderRadius: BorderRadius.circular(5),
                //             boxShadow: [
                //               BoxShadow(
                //                 color: Colors.grey.withOpacity(0.3),
                //                 blurRadius: 5,
                //                 offset: const Offset(0, 3),
                //               ),
                //             ],
                //           ),
                //           child: Text(
                //             isClick
                //                 ? AppStrings.exchangeOnlyUsedOil
                //                 : AppStrings.exchangeOtherWaste,
                //             style: AppThemes.textStyle_1(16)
                //                 .copyWith(fontWeight: FontWeight.bold),
                //             textAlign: TextAlign.center,
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),

                const SizedBox(height: 20),
                if (isClick) const OilPacjages(),
                const SizedBox(height: 20),
                const OrderDoneItem(
                  title: 'كوكبنا أخضر',
                  subTitle:
                      'ساعدينا في التخلص من الزيت المستعمل من أجل الحفاظ علي البيئة، والإعتماد علية لإنتاج الطاقة المتجددة',
                  image: 'assets/images/earth.png',
                ),
                const SizedBox(height: 10),

                // SecondTextField(
                //   controller: nameController,
                //   hintText: AppStrings.name,
                //   validator: (value) {
                //     return value!.isValidName() ? null : AppStrings.nameValidate;
                //   },
                // ),
                // const SizedBox(height: 20),
                // SecondTextField(
                //   controller: phoneController,
                //   hintText: AppStrings.phoneNumber,
                //   keyboardType: TextInputType.phone,
                //   validator: (value) {
                //     return value!.isValidPhone()
                //         ? null
                //         : AppStrings.phoneValidate;
                //   },
                //   onChanged: (value) {
                //     value.length < AppStrings.phoneCounteryCode.length
                //         ? phoneController.text = AppStrings.phoneCounteryCode
                //         : value;
                //   },
                //   onTap: () {
                //     phoneController.value = TextEditingValue(
                //       text: phoneController.text,
                //       selection: TextSelection.collapsed(
                //           offset: phoneController.text.length),
                //     );
                //   },
                // ),
                // const SizedBox(height: 20),
                // SecondTextField(
                //   controller: cityController,
                //   hintText: AppStrings.city,
                //   validator: (value) {
                //     return value!.isNotEmptyField()
                //         ? null
                //         : AppStrings.emptyValidate;
                //   },
                // ),
                // const SizedBox(height: 20),
                // SecondTextField(
                //   controller: addressController,
                //   hintText: AppStrings.address,
                //   validator: (value) {
                //     return value!.isNotEmptyField()
                //         ? null
                //         : AppStrings.emptyValidate;
                //   },
                // ),
                // const SizedBox(height: 20),
                // SecondTextField(
                //   controller: locationController,
                //   hintText: AppStrings.location,
                //   validator: (value) {
                //     return value!.isNotEmptyField()
                //         ? null
                //         : AppStrings.emptyValidate;
                //   },
                //   suffixIcon: IconButton(
                //     splashRadius: 25,
                //     onPressed: () async {
                //       await getCurrentPosition(context);
                //     },
                //     icon: const Icon(
                //       Icons.location_on_outlined,
                //       color: AppColors.primaryColor,
                //     ),
                //   ),
                //   onTap: () async {
                //     // await getCurrentPosition(context);
                //   },
                // ),
                // const SizedBox(height: 20),
                // SecondTextField(
                //   controller: dateController,
                //   hintText: AppStrings.arriveTime,
                //   validator: (value) {
                //     return value!.isNotEmptyField()
                //         ? null
                //         : AppStrings.emptyValidate;
                //   },
                //   suffixIcon: IconButton(
                //     splashRadius: 25,
                //     onPressed: () async {
                //       showDatepicker(context).then((pickedDate) {
                //         if (pickedDate != null) {
                //           setState(() {
                //             dateController.text =
                //                 DateFormat('yyyy-MM-dd').format(pickedDate);
                //           });
                //         } else {
                //           showSnackbar(
                //               context, 'لم يتم اختيار موعد التوصيل', false);
                //         }
                //       });
                //     },
                //     icon: const Icon(
                //       Icons.date_range_rounded,
                //       color: AppColors.primaryColor,
                //     ),
                //   ),
                //   onTap: () {},
                // ),
                // const SizedBox(height: 30),
              ],
            ),
          ),
        ));
  }

  onChange(value) {
    setState(() {
      isClick = value;
    });
  }
}

class OilPacjages extends StatefulWidget {
  const OilPacjages({Key? key}) : super(key: key);

  @override
  State<OilPacjages> createState() => _OilPacjagesState();
}

class _OilPacjagesState extends State<OilPacjages> {
  List<OilPackage> packages = [];

  @override
  void initState() {
    BlocProvider.of<AddExchangeBloc>(context).add(const GetOilPackages());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddExchangeBloc, AddExchangeState>(
      builder: (context, state) {
        if (state is LoadingPackagesState) {
          return const LoadingWidget(
            isSmall: true,
          );
        }

        if (state is LoadedPackagesState) {
          packages = state.package;
        }

        return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => OilPackageItem(
                  package: packages[index],
                  index: index,
                ),
            separatorBuilder: (context, index) => const SizedBox(
                  height: 15,
                ),
            itemCount: packages.length);
      },
    );
  }
}

class OilPackageItem extends StatefulWidget {
  final OilPackage package;
  final int index;

  const OilPackageItem({Key? key, required this.package, required this.index})
      : super(key: key);

  @override
  State<OilPackageItem> createState() => _OilPackageItemState();
}

class _OilPackageItemState extends State<OilPackageItem> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Card(
        elevation: 5,
        color: AppColors.sheetColor,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Column(
              children: [
                Container(
                  height: 180,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage("assets/images/plastic.jpeg"),
                          fit: BoxFit.fill)),
                ),
                Container(
                  height: 150,
                  width: double.infinity,
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text.rich(
                          textAlign: TextAlign.center,
                          TextSpan(children: [
                            TextSpan(
                                text: "باقه",
                                style: AppThemes.textStyle_4(16)
                                    .copyWith(color: Colors.black)),
                            TextSpan(
                                text: " ${widget.package.oilNum} ",
                                style: AppThemes.textStyle_4(18)
                                    .copyWith(color: AppColors.primaryColor)),
                            TextSpan(
                                text: "كيلو زيت مستعمل و\n",
                                style: AppThemes.textStyle_4(16)
                                    .copyWith(color: Colors.black)),
                            TextSpan(
                                text: " ${widget.package.canNum} ",
                                style: AppThemes.textStyle_4(18)
                                    .copyWith(color: AppColors.primaryColor)),
                            TextSpan(
                                text: "كانزات و",
                                style: AppThemes.textStyle_4(16)
                                    .copyWith(color: Colors.black)),
                            TextSpan(
                                text: " ${widget.package.plasticNum} ",
                                style: AppThemes.textStyle_4(18)
                                    .copyWith(color: AppColors.primaryColor)),
                            TextSpan(
                                text: "ذجاجات بلاستيك",
                                style: AppThemes.textStyle_4(16)
                                    .copyWith(color: Colors.black)),
                          ])),
                      // Text(
                      //   "باقه 4 كيلو زيت مستعمل و\n 10 كانزات و 10 ذجاجات بلاستيك",
                      //   textAlign: TextAlign.center,

                      // ),
                      BlocBuilder<AddExchangeBloc, AddExchangeState>(
                        builder: (context, state) {
                          if (state is LoadingAddExchangeState) {
                            if (selectedIndex == widget.index) {
                              return const LoadingWidget(isSmall: true);
                            }
                          } else if (state is ErrorAddExchangeState) {
                            if (selectedIndex == widget.index) {
                              Future.delayed(Duration.zero, () async {
                                showSnackbar(context, state.message, false);
                              });
                            }
                          } else if (state is AddedExchangeState) {
                            if (selectedIndex == widget.index) {
                              Future.delayed(Duration.zero, () async {
                                showSnackbar(
                                    context, 'تم عمل التبديل بنجاح', true);
                                AppRoutes.goTo(
                                    context,
                                    ExchangeDonePage(
                                      exchange: state.exchange,
                                    ));
                              });
                            }
                          } else if (state is FailedAddExchangeState) {
                            if (selectedIndex == widget.index) {
                              Future.delayed(Duration.zero, () async {
                                showSnackbar(context, 'فشل عمل التبديل', false);
                              });
                            }
                          }

                          return PrimaryButton(
                            text: AppStrings.replaceNow,
                            style: AppThemes.textStyle_10,
                            onPressed: () {
                              setState(() {
                                selectedIndex = widget.index;
                              });
                              final AddExchangeRequest exchange =
                                  AddExchangeRequest(
                                userId: LocalData.data.userId,
                                quantity: widget.package.oilNum,
                                price: widget.package.price,
                                canQun: widget.package.canNum,
                                plasticQun: widget.package.plasticNum,
                              );
                              BlocProvider.of<AddExchangeBloc>(context)
                                  .add(CreateExchangeEvent(exchange: exchange));
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(boxShadow: [
                      BoxShadow(
                        blurRadius: 5,
                        color: Colors.grey.withOpacity(0.4),
                      ),
                    ], color: Colors.white),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: Text(
                      " ${widget.package.name} ",
                      textAlign: TextAlign.center,
                      style: AppThemes.textStyle_4(16)
                          .copyWith(color: Colors.black),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(28, 59, 80, 1.0),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 5,
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ],
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: Text("${widget.package.price} جنيه",
                        textAlign: TextAlign.center,
                        style: AppThemes.textStyle_4(16)
                            .copyWith(color: Colors.white)),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
