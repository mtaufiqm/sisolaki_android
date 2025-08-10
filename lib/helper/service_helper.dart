import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';

class ServiceHelper{
  Future<bool> checkCurrentInternetStatus() async {
    try {
      var connectivityStatus = await Connectivity().checkConnectivity();
      if(connectivityStatus.isEmpty){
        return false;
      }
      if(connectivityStatus.contains(ConnectivityResult.mobile)){
        return true;
      }
      if(connectivityStatus.contains(ConnectivityResult.wifi)){
        return true;
      }
      if(connectivityStatus.contains(ConnectivityResult.vpn)){
        return true;
      }
      if(connectivityStatus.contains(ConnectivityResult.ethernet)){
        return true;
      }
      return false;
    } catch(err){
      log("Failed to Check InternetConnectivity");
      return false;
    }
  }
}