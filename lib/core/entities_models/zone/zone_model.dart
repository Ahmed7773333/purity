class ZoneResponse {
  List<ZoneModel>? data;

  ZoneResponse({this.data});

  ZoneResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <ZoneModel>[];
      json['data'].forEach((v) {
        data!.add(ZoneModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ZoneModel {
  String? id;
  String? name;
  String? description;
  List<AreaModel>? area;

  ZoneModel({this.id, this.name, this.description, this.area});

  ZoneModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    name = json['name'];
    description = json['description'];
    if (json['area'] != null) {
      area = <AreaModel>[];
      json['area'].forEach((v) {
        area!.add(AreaModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    if (area != null) {
      data['area'] = area!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AreaModel {
  String? id;
  String? name;
  String? zoneId;
  String? workDays;
  String? shoppingPrice;

  AreaModel(
      {this.id, this.name, this.zoneId, this.workDays, this.shoppingPrice});

  AreaModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    name = json['name'];
    zoneId = json['zone_id'].toString();
    workDays = json['work_days'];
    if (json['shopping_price'] != null) {
      shoppingPrice = json['shopping_price'].toString();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['zone_id'] = zoneId;
    data['work_days'] = workDays;
    data['shopping_price'] = shoppingPrice;
    return data;
  }
}
