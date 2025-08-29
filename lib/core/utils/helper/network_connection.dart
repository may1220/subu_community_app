import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

abstract class NetworkConnection {
  Future<bool> get isConnected;
}

@LazySingleton(as: NetworkConnection)
class NetworkConnectionImpl implements NetworkConnection {
  //Platform.isIOS ? Future.value(true) :
  @override
  Future<bool> get isConnected => getConnection();
  Future<bool> getConnection() async {
    bool _isConnect;
    var connectivityResult = await (Connectivity().checkConnectivity());
    debugPrint('connection result $connectivityResult');

    if (connectivityResult == ConnectivityResult.mobile) {
      // I am connected to a mobile network.

      _isConnect = true;
    } else if (connectivityResult == ConnectivityResult.wifi) {
      // I am connected to a wifi network.

      _isConnect = true;
    } else if (connectivityResult == ConnectivityResult.ethernet) {
      // I am connected to a wifi network.

      _isConnect = true;
    } else {
      _isConnect = false;
    }
    return _isConnect;
  }
}
