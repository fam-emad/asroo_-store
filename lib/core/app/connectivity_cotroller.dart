import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityCotroller {
  ConnectivityCotroller._();
  static final ConnectivityCotroller _instance = ConnectivityCotroller._();
  static ConnectivityCotroller get instance => _instance;
  ValueNotifier<bool> isConnected = ValueNotifier(true);
  
  
  Future<void> init() async {
    // Initialize connectivity monitoring here
    final result = await Connectivity().checkConnectivity();
    isInternetConnected(result);
    Connectivity().onConnectivityChanged.listen( isInternetConnected);  
  }

  bool isInternetConnected(List<ConnectivityResult> result) {
    if (result.contains(ConnectivityResult.none) ) {
      isConnected.value = false;
      return false;
    } else if (result.contains(ConnectivityResult.mobile) ||
        result.contains(ConnectivityResult.wifi)) {
      isConnected.value = true;
      return true;
    }
    return false;
  }
}
