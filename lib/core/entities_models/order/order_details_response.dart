import 'dart:convert';

class OrderDetailsResponse {
  final int? id;
  final int? orderNum;
  final int? userId;
  final int? oilQuantity;
  final int? canQun;
  final int? plasticQun;
  final List<OrderProduct>? products;
  final List<OrderOffer>? offers;
  final String? orderType;
  final String? address;
  final String? city;
  final String? location;
  final String? arriveTime;
  final String? phone;
  final double? requiredMoney;
  final double? earn;
  final double? shoppingPrice;
  final String? deviceToken;
  final int? areaId;
  final String? status;
  final int? done;
  final String? createdAt;

  OrderDetailsResponse({
    this.id,
    this.orderNum,
    this.userId,
    this.oilQuantity,
    this.canQun,
    this.plasticQun,
    this.products,
    this.offers,
    this.orderType,
    this.address,
    this.city,
    this.location,
    this.arriveTime,
    this.phone,
    this.requiredMoney,
    this.earn,
    this.shoppingPrice,
    this.deviceToken,
    this.areaId,
    this.status,
    this.done,
    this.createdAt,
  });

  factory OrderDetailsResponse.fromJson(Map<String, dynamic> json) {
    return OrderDetailsResponse(
      id: int.tryParse(json['id']?.toString() ?? ''),
      orderNum: int.tryParse(json['order_num']?.toString() ?? ''),
      userId: int.tryParse(json['user_id']?.toString() ?? ''),
      oilQuantity: int.tryParse(json['oil_quantity']?.toString() ?? ''),
      canQun: int.tryParse(json['can_qun']?.toString() ?? ''),
      plasticQun: int.tryParse(json['plastic_qun']?.toString() ?? ''),
      // The API returns 'products' as a JSON string, so we must decode it.
      products: json['products'] != null
          ? (json['products'] is String
                  ? jsonDecode(json['products']) as List
                  : json['products'] as List)
              .map((i) => OrderProduct.fromJson(i))
              .toList()
          : [],
      // The API returns 'offers' as a JSON string, so we must decode it.
      offers: json['offers'] != null
          ? (json['offers'] is String
                  ? jsonDecode(json['offers']) as List
                  : json['offers'] as List)
              .map((i) => OrderOffer.fromJson(i))
              .toList()
          : [],
      orderType: json['order_type'],
      address: json['address'],
      city: json['city'],
      location: json['location'],
      arriveTime: json['arrive_time'],
      phone: json['phone'],
      requiredMoney: double.tryParse(json['required_money']?.toString() ?? ''),
      earn: double.tryParse(json['earn']?.toString() ?? ''),
      shoppingPrice: double.tryParse(json['shopping_price']?.toString() ?? ''),
      deviceToken: json['device_token'],
      areaId: int.tryParse(json['area_id']?.toString() ?? ''),
      status: json['status'],
      done: int.tryParse(json['done']?.toString() ?? ''),
      createdAt: json['created_at'],
    );
  }
}

class OrderProduct {
  final int? id;
  final String? name;
  final String? description;
  final String? image;
  final double? price;
  final double? discount;
  final int? quantity;
  final int? isGift;
  final int? categoryId;

  OrderProduct({
    this.id,
    this.name,
    this.description,
    this.image,
    this.price,
    this.discount,
    this.quantity,
    this.isGift,
    this.categoryId,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      // Handles both 'id' and 'product_id' if present
      id: int.tryParse(json['id']?.toString() ?? '') ??
          int.tryParse(json['product_id']?.toString() ?? ''),
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: double.tryParse(json['price']?.toString() ?? ''),
      discount: double.tryParse(json['discount']?.toString() ?? ''),
      // Mapped from 'product_num'
      quantity: int.tryParse(json['product_num']?.toString() ?? ''),
      isGift: int.tryParse(json['is_gift']?.toString() ?? ''),
      categoryId: int.tryParse(json['category_id']?.toString() ?? ''),
    );
  }
}

class OrderOffer {
  final int? id;
  final String? name;
  final String? image;
  final double? price;
  final int? quantity;
  final int? oilQuantity;
  final String? color;
  final double? discount;
  final List<OrderProduct>? products;

  OrderOffer({
    this.id,
    this.name,
    this.image,
    this.price,
    this.quantity,
    this.oilQuantity,
    this.color,
    this.discount,
    this.products,
  });

  factory OrderOffer.fromJson(Map<String, dynamic> json) {
    return OrderOffer(
      // Handles both 'id' and 'offer_id'
      id: int.tryParse(json['id']?.toString() ?? '') ??
          int.tryParse(json['offer_id']?.toString() ?? ''),
      name: json['name'],
      image: json['image'],
      price: double.tryParse(json['price']?.toString() ?? ''),
      // Mapped from 'offer_num'
      quantity: int.tryParse(json['offer_num']?.toString() ?? ''),
      oilQuantity: int.tryParse(json['oil_quantity']?.toString() ?? ''),
      color: json['color'],
      discount: double.tryParse(json['discount']?.toString() ?? ''),
      products: json['products'] != null
          ? (json['products'] is String
                  ? jsonDecode(json['products']) as List
                  : json['products'] as List)
              .map((i) => OrderProduct.fromJson(i))
              .toList()
          : [],
    );
  }
}
