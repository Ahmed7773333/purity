class UserAddress {
  String? city;
  String? address;
  String? location;
  String? phone;
  String? date;
  String? zoneId;
  String? area;
  String? areaId;
  String? shoppingPrice;

  UserAddress(
      {this.city,
      this.address,
      this.location,
      this.phone,
      this.date,
      this.zoneId,
      this.area,
      this.areaId,
      this.shoppingPrice});

  UserAddress.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    address = json['address'];
    location = json['location'];
    phone = json['phone'];
    date = json['date'];
    zoneId = json['zone_id']?.toString();
    area = json['area'];
    areaId = json['area_id']?.toString();
    shoppingPrice = json['shopping_price']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['city'] = city;
    data['address'] = address;
    data['location'] = location;
    data['phone'] = phone;
    data['date'] = date;
    data['zone_id'] = zoneId;
    data['area'] = area;
    data['area_id'] = areaId;
    data['shopping_price'] = shoppingPrice;
    return data;
  }
}
