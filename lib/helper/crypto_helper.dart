import 'dart:convert';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/auth/role.dart';

class CryptoHelper{
  static User? parseFromJwt(String jwtString){
    try{
      JWT jwtObj = JWT.decode(jwtString);
      var decodedJwtPayload = jwtObj.payload;
      if(!(decodedJwtPayload is Map<String,dynamic>)){
        return null;
      }
      String username = decodedJwtPayload["username"];
      List<String> roles = (decodedJwtPayload["roles"] as List<dynamic>).cast<String>();
      return User(username,username,roles.map((el){
        return Role(el);
      }).toList(),jwtString);
    } catch(e){
      print("ERROR PARSE JWT ${e}");
      return null;
    }
  }
}