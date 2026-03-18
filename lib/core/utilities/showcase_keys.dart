import 'package:flutter/material.dart';

/// Central registry for all ShowCase keys used across the app.
/// Each component imports this file and uses its designated key.
class ShowcaseKeys {
  ShowcaseKeys._();

  /// Key for the wallet widget in the AppBar
  static final GlobalKey walletKey = GlobalKey(debugLabel: 'walletShowcase');

  /// Key for the contributions list widget
  static final GlobalKey contributionsKey =
      GlobalKey(debugLabel: 'contributionsShowcase');

  /// Key for the packages banner widget
  static final GlobalKey bannerKey = GlobalKey(debugLabel: 'bannerShowcase');

  /// Key for the shipping details order form
  static final GlobalKey orderFormKey =
      GlobalKey(debugLabel: 'orderFormShowcase');

  /// Key for the exchange tab in BottomNavigationBar
  static final GlobalKey exchangeTabKey =
      GlobalKey(debugLabel: 'exchangeTabShowcase');

  /// Returns all home page showcase keys in order
  static List<GlobalKey> get homePageKeys =>
      [walletKey, exchangeTabKey, contributionsKey, bannerKey];
}
