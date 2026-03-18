import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class NetworkInfo {
  Future<bool> get isNetworkConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final InternetConnection connectionChecker;

  NetworkInfoImpl({
    required this.connectionChecker,
  });

  @override
  // Changed .hasConnection to .hasInternetAccess
  Future<bool> get isNetworkConnected => connectionChecker.hasInternetAccess;
}