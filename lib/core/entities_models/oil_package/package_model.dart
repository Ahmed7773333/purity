class OilPackagesResponse {
  final List<OilPackage> data;

  OilPackagesResponse({required this.data});

  factory OilPackagesResponse.fromJson(Map<String, dynamic> json) {
    return OilPackagesResponse(
      data: json['data'] != null
          ? (json['data'] as List).map((i) => OilPackage.fromJson(i)).toList()
          : [],
    );
  }
}

class OilPackage {
  final int id;
  final String name;
  final int oilNum;
  final int canNum;
  final int plasticNum;
  final double price;

  OilPackage({
    required this.id,
    required this.name,
    required this.oilNum,
    required this.canNum,
    required this.plasticNum,
    required this.price,
  });

  factory OilPackage.fromJson(Map<String, dynamic> json) {
    return OilPackage(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      oilNum: int.tryParse(json['oil_num'].toString()) ?? 0,
      canNum: int.tryParse(json['can_num'].toString()) ?? 0,
      plasticNum: int.tryParse(json['plastic_num'].toString()) ?? 0,
      price: double.tryParse(json['price'].toString()) ?? 0.0,
    );
  }
}
