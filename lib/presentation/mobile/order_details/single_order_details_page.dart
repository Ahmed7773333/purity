import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/get_order_details_bloc/get_order_details_bloc.dart';
import 'package:purity/core/entities_models/order/order_details_response.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/injections_init.dart' as injections;

class SingleOrderDetailsPage extends StatelessWidget {
  final int orderId;
  const SingleOrderDetailsPage({Key? key, required this.orderId})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          injections.inj<GetOrderDetailsBloc>()
            ..add(GetOrderDetailsEventStart(orderId: orderId)),
      child: Scaffold(
        // backgroundColor: AppColors.backgroungColor_2,
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              iconTheme: IconThemeData(color: AppColors.backgroungColor_2),
              pinned: true,
              title: Text(
                'تفاصيل الطلب',
                style: TextStyle(color: AppColors.backgroungColor_2),
              ), // Arabic for 'Order Details'
              backgroundColor: AppColors.primaryColor,
              // Back button is automatic
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: BlocBuilder<GetOrderDetailsBloc, GetOrderDetailsState>(
                builder: (context, state) {
                  if (state is GetOrderDetailsLoading) {
                    return const LoadingWidget();
                  } else if (state is GetOrderDetailsError) {
                    return Center(child: Text(state.message));
                  } else if (state is GetOrderDetailsLoaded) {
                    // print(state.orderDetails.status);
                    return _buildBody(context, state.orderDetails);
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, OrderDetailsResponse order) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Order Header Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  'طلب #${order.orderNum ?? order.id}',
                  style: AppThemes.textStyle_25.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status ?? 'جاري المراجعة',
                    style: AppThemes.textStyle_1(16).copyWith(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          'تاريخ الطلب',
                          style: AppThemes.textStyle_1(
                            12,
                          ).copyWith(color: AppColors.descFontColor),
                        ),
                        Text(
                          order.createdAt?.split(' ')[0] ?? '',
                          style: AppThemes.textStyle_1(14).copyWith(
                            color: AppColors.blackColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    if (order.arriveTime != null)
                      Column(
                        children: [
                          Text(
                            'وقت الوصول',
                            style: AppThemes.textStyle_1(
                              12,
                            ).copyWith(color: AppColors.descFontColor),
                          ),
                          Text(
                            order.arriveTime!,
                            style: AppThemes.textStyle_1(14).copyWith(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Recycling Items Section (Oil, Cans, Plastic)
          if ((order.oilQuantity ?? 0) > 0 ||
              (order.canQun ?? 0) > 0 ||
              (order.plasticQun ?? 0) > 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('المخلفات المستبدلة'),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if ((order.oilQuantity ?? 0) > 0)
                        _buildRecyclingItem(
                          'assets/images/oil-3.png',
                          'زيت',
                          '${order.oilQuantity} لتر',
                          '${((order.oilQuantity ?? 0) * LocalData.data.oilPrice).toPrecision(2)} ج.م',
                        ),
                      if ((order.canQun ?? 0) > 0)
                        _buildRecyclingItem(
                          'assets/images/can.png',
                          'كانز',
                          '${order.canQun} قطعة',
                          '${((order.canQun ?? 0) * LocalData.data.canPrice).toPrecision(2)} ج.م',
                        ),
                      if ((order.plasticQun ?? 0) > 0)
                        _buildRecyclingItem(
                          'assets/images/plastic.png',
                          'بلاستيك',
                          '${order.plasticQun} قطعة',
                          '${((order.plasticQun ?? 0) * LocalData.data.plasticPrice).toPrecision(2)} ج.م',
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),

          // User Details Card
          _buildSectionTitle('بيانات التوصيل'),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                _buildDetailRow(
                  Icons.location_on_outlined,
                  'العنوان',
                  '${order.city ?? ""}, ${order.address ?? ""}',
                ),
                const Divider(height: 20),
                _buildDetailRow(
                  Icons.phone_outlined,
                  'رقم الهاتف',
                  order.phone ?? 'غير متوفر',
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Products Section
          if (order.products != null && order.products!.isNotEmpty) ...[
            _buildSectionTitle('المنتجات'),
            ...order.products!.map(
              (p) => _buildProductItem(
                name: p.name ?? '',
                qty: p.quantity ?? 0,
                price: p.price ?? 0,
                image: p.image,
              ),
            ),
            const SizedBox(height: 20),
          ],

          // Offers Section
          if (order.offers != null && order.offers!.isNotEmpty) ...[
            _buildSectionTitle('العروض'),
            ...order.offers!.map(
              (p) => _buildProductItem(
                name: p.name ?? '',
                qty: p.quantity ?? 0,
                price: p.price ?? 0,
                image: p.image,
                isOffer: true,
                subProducts: p.products,
              ),
            ),
            const SizedBox(height: 20),
          ],

          if ((order.products == null || order.products!.isEmpty) &&
              (order.offers == null || order.offers!.isEmpty)) ...[
            // If only recycling, maybe show a message or just nothing for products
          ],

          // Payment Summary
          _buildSectionTitle('تفاصيل الدفع'),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                if ((order.earn ?? 0) > 0)
                  _buildSummaryRow(
                    'نقاط / رصيد مكتسب',
                    '${order.earn} ج.م',
                    color: AppColors.primaryColor,
                  ),
                if ((order.shoppingPrice ?? 0) > 0) const SizedBox(height: 10),
                if ((order.shoppingPrice ?? 0) > 0)
                  _buildSummaryRow(
                    'تكلفة التوصيل',
                    '${order.shoppingPrice} ج.م',
                  ),
                const Divider(height: 20),
                Builder(
                  builder: (context) {
                    double totalPrice = order.requiredMoney ?? 0;
                    if (totalPrice == 0) {
                      // Calculate total from products and offers
                      if (order.products != null) {
                        for (var p in order.products!) {
                          totalPrice += (p.price ?? 0) * (p.quantity ?? 1);
                        }
                      }
                      if (order.offers != null) {
                        for (var o in order.offers!) {
                          totalPrice += (o.price ?? 0) * (o.quantity ?? 1);
                        }
                      }
                    }

                    return Column(
                      children: [
                        // _buildSummaryRow('اجمالي المبلغ',
                        //     '${totalPrice.toPrecision(2)} + ${order.shoppingPrice ?? 0}',
                        //     isTotal: true),
                        // const Divider(height: 20),
                        _buildSummaryRow(
                          'المطلوب دفعه',
                          '${(totalPrice).toPrecision(2)} ج.م',
                          isTotal: true,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String title,
    String value, {
    bool isTotal = false,
    Color? color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppThemes.textStyle_1(isTotal ? 18 : 16).copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: AppColors.blackColor,
          ),
        ),
        Text(
          value,
          style: AppThemes.textStyle_1(isTotal ? 18 : 16).copyWith(
            fontWeight: FontWeight.bold,
            color:
                color ??
                (isTotal ? AppColors.primaryColor : AppColors.blackColor),
          ),
        ),
      ],
    );
  }

  Widget _buildRecyclingItem(
    String imagePath,
    String label,
    String value,
    String price,
  ) {
    return Column(
      children: [
        Image.asset(
          imagePath,
          height: 40,
          width: 40,
          errorBuilder: (c, e, s) => const Icon(
            Icons.recycling,
            size: 40,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Text(
          price,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 5),
      child: Text(
        title,
        style: AppThemes.textStyle_20.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primaryColor, size: 20),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppThemes.textStyle_1(
                  14,
                ).copyWith(color: AppColors.descFontColor),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: AppThemes.textStyle_1(
                  16,
                ).copyWith(fontWeight: FontWeight.w600),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductItem({
    required String name,
    required int qty,
    required double price,
    String? image,
    bool isOffer = false,
    List<OrderProduct>? subProducts,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                  image: image != null && image.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(
                            image,
                          ), // Assuming URL, or wrap with error builder
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: image == null || image.isEmpty
                    ? Icon(
                        isOffer ? Icons.local_offer : Icons.shopping_bag,
                        color: Colors.grey.shade400,
                      )
                    : null,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppThemes.textStyle_1(
                        16,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'الكمية: $qty',
                      style: AppThemes.textStyle_1(
                        14,
                      ).copyWith(color: AppColors.descFontColor),
                    ),
                  ],
                ),
              ),
              Text(
                '$price ج.م',
                style: AppThemes.textStyle_1(16).copyWith(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // if (subProducts != null && subProducts.isNotEmpty) ...[
          //   const Padding(
          //     padding: EdgeInsets.symmetric(vertical: 8.0),
          //     child: Divider(),
          //   ),
          //   Align(
          //     alignment: Alignment.centerRight,
          //     child: Text('محتويات العرض:',
          //         style: AppThemes.textStyle_1(12)
          //             .copyWith(color: AppColors.descFontColor)),
          //   ),
          //   ...subProducts.map((p) => Padding(
          //         padding: const EdgeInsets.only(top: 4.0),
          //         child: Row(
          //           children: [
          //             const Icon(Icons.circle,
          //                 size: 6, color: AppColors.primaryColor),
          //             const SizedBox(width: 8),
          //             Text(
          //               'منتج #${p.id} (الكمية: ${p.quantity})',
          //               style: AppThemes.textStyle_1(12),
          //             ),
          //           ],
          //         ),
          //       )),
          // ],
        ],
      ),
    );
  }
}
