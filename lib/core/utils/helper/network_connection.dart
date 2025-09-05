import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:http/http.dart' as http;

abstract class NetworkConnection {
  Future<bool> get isConnected;
}

@LazySingleton(as: NetworkConnection)
class NetworkConnectionImpl implements NetworkConnection {
  //Platform.isIOS ? Future.value(true) :
  @override
  Future<bool> get isConnected => getConnection();
  Future<bool> getConnection() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    debugPrint('connection result $connectivityResult');
    // bool isConnected = await hasInternetConnection();
    // if (!isConnected) {
    //   debugPrint("No internet connection!");
    // } else {
    //   debugPrint("Internet is working!");
    // }
    bool hasNetwork = connectivityResult.any((result) =>
        result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.ethernet);
    return hasNetwork;
  }
}

Future<bool> hasInternetConnection() async {
  try {
    final response = await http
        .get(Uri.parse('https://www.google.com'))
        .timeout(Duration(seconds: 5));
    print("Response code: ${response.statusCode} $response");
    return response.statusCode == 200;
  } catch (e) {
    return false;
  }
}
