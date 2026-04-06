import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sisolaki/helper/crypto_helper.dart';
import 'package:sisolaki/models/auth/user.dart';

class LocalStorage{
  static FlutterSecureStorage? localStorage;
  static Future<void> initLocalStorage() async {
    if(localStorage == null){
      localStorage = await FlutterSecureStorage();
    }
  }

  static FlutterSecureStorage getStorage(){
    if(localStorage == null){
      throw Exception("Local Storage have not initialized");
    }
    return LocalStorage.localStorage!;
  }

  static Future<User?> getUser() async{
    try {
      String? jwtTokenString = await LocalStorage.getStorage().read(key:"jwt");
      if(jwtTokenString == null){
        return null;
      }
      //USER
      User? user = CryptoHelper.parseFromJwt(jwtTokenString!);
      return user;
    } catch(err) {
      await LocalStorage.getStorage().delete(key: "jwt");
      await LocalStorage.getStorage().delete(key: "details");
      return null;
    }
  }

  static Future<void> logout() async {
    try {
      await LocalStorage.getStorage().delete(key: "jwt");
      await LocalStorage.getStorage().delete(key: "details");
      await LocalStorage.getStorage().deleteAll();
    } catch(err){
    }

  }
}