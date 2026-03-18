import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:purity/core/entities_models/user/user.dart';
import 'package:purity/core/entities_models/user/user_model.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/presentation/mobile/splash/splash_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalData {
  LocalData._();

  static LocalData? _instance;

  static LocalData get data => _instance ??= LocalData._();

  init() async {
    sharedPreferences = await SharedPreferences.getInstance();
    isChecked = false;
    token = getUserToken;
    phone = getUserPhone;
    showSnackbarOnly = false;
  }

  late SharedPreferences sharedPreferences;
  late bool isChecked;
  late String token;
  late String phone;
  late bool showSnackbarOnly;

  int get userId => getUser.id;

  double get oilPrice {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'oil_price') {
        return double.parse(info['value'].toString()).toPrecision(2);
      }
    }
    return 18.0;
  }

  double get canPrice {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'can_price') {
        return double.parse(info['value'].toString()).toPrecision(2);
      }
    }
    return 1.0;
  }

  double get plasticPrice {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'plastic_price') {
        return double.parse(info['value'].toString()).toPrecision(2);
      }
    }
    return 1.0;
  }

  double get shippingPrice {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'shipping_price') {
        return double.parse(info['value']).toPrecision(2);
        // return double.parse(info['value'].toString().split(':')[1]).toPrecision(2);
      }
    }
    return 20.0;
  }

  int get lessOilQuantity {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'less_oil_quantity') {
        return int.parse(info['value'].toString());
      }
    }
    return 3;
  }

  List get invites {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'invites') {
        return info['value'].toString().split(',');
      }
    }
    return [];
  }

  String get androidAppLink {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'android_app_link') {
        return info['value'].toString();
      }
    }
    return '';
  }

  String get iosAppLink {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'ios_app_link') {
        return info['value'].toString();
      }
    }
    return '';
  }

  String get webLink {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'website_link') {
        return info['value'].toString();
      }
    }
    return '';
  }

  String get marketShopping {
    for (var info in LocalData.data.getInfo) {
      if (info['name'] == 'market_shopping') {
        return info['value'].toString();
      }
    }
    return '0';
  }

  bool get isUserRememberLogin =>
      sharedPreferences.getString(AppStrings.loginKey) != AppStrings.nullValue;

  String get getUserToken {
    return sharedPreferences.getString(AppStrings.tokenKey) ??
        AppStrings.nullValue;
  }

  User get getUser {
    final String userJson =
        sharedPreferences.getString(AppStrings.userKey) ?? AppStrings.nullValue;
    User user =
        UserModel.fromJson(json.decode(userJson) as Map<String, dynamic>);
    return user;
  }

  String get userJson {
    final String userJson =
        sharedPreferences.getString(AppStrings.userKey) ?? AppStrings.nullValue;
    return userJson;
  }

  List get getInfo {
    final infoJson = sharedPreferences.getString(AppStrings.infoKey);
    if (infoJson != null) {
      List info = jsonDecode(infoJson);
      return info;
    }
    return [];
  }

  String get getUserPhone {
    return sharedPreferences.getString(AppStrings.phoneKey) ??
        AppStrings.nullValue;
  }

  String? get getOrderPhone {
    return sharedPreferences.getString(AppStrings.orderPhoneKey);
  }

  String get getDeviceToken {
    return sharedPreferences.getString(AppStrings.deviceTokenKey) ?? '';
  }

  String get getOrderAddress {
    return sharedPreferences.getString(AppStrings.orderAddressKey) ?? '';
  }

  String get getOrderCity {
    return sharedPreferences.getString(AppStrings.orderCityKey) ?? '';
  }

  String get getUserRememberLogin {
    return sharedPreferences.getString(AppStrings.loginKey) ??
        AppStrings.nullValue;
  }

  cacheUserToken(String token) {
    this.token = token;
    sharedPreferences.setString(AppStrings.tokenKey, token);
  }

  Future<bool> cacheUser(String userJson) async {
    return await sharedPreferences.setString(AppStrings.userKey, userJson);
  }

  cacheInfo(String infoJson) {
    sharedPreferences.setString(AppStrings.infoKey, infoJson);
  }

  cacheUserPhone(String phone) {
    this.phone = phone;
    sharedPreferences.setString(AppStrings.phoneKey, phone);
  }

  cacheOrderAddress(String address) {
    sharedPreferences.setString(AppStrings.orderAddressKey, address);
  }

  cacheOrderCity(String city) {
    sharedPreferences.setString(AppStrings.orderCityKey, city);
  }

  cacheOrderPhone(String phone) {
    sharedPreferences.setString(AppStrings.orderPhoneKey, phone);
  }

  cacheDeviceToken(String token) {
    sharedPreferences.setString(AppStrings.deviceTokenKey, token);
  }

  bool? getShowCase(key) {
    return sharedPreferences.getBool(key);
  }

  cacheShowCase(key) {
    sharedPreferences.setBool(key, true);
  }

  setUserRememberLogin() {
    sharedPreferences.setString(
      AppStrings.loginKey,
      isChecked ? AppStrings.rememberValue : AppStrings.nullValue,
    );
  }

  logout(BuildContext context) {
    isChecked = false;
    token = AppStrings.nullValue;
    sharedPreferences.setString(AppStrings.loginKey, AppStrings.nullValue);
    sharedPreferences.setString(AppStrings.tokenKey, AppStrings.nullValue);
    AppRoutes.moveTo(context, const SplashPage());
  }
}
