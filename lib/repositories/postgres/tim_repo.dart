import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/pegawai/tim.dart';

class TimRepo {
  final String readAllUrl = "/api/tim";
  final String readDetailsByUuidUrl = "/api/tim/item/#1";

  Future<List<Tim>> readAll() async {
    var response = await InitRequest.get(this.readAllUrl);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is List<dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    List<Tim> listObject = [];
    for(var item in jsonBody){
      var object = Tim.fromJson(item as Map<String,dynamic>);
      listObject.add(object);
    }
    return listObject;
  }

  Future<Tim> read(dynamic id) async {
    return Tim.fromJson({});
  }

  Future<TimWithPegawai> readDetailsByUuid(String id) async {
    var response = await InitRequest.get(this.readDetailsByUuidUrl.replaceFirst("#1", id));
    InitRequest.handleError(response);
    try {
      var jsonBody = jsonDecode(response.body);
      if(!(jsonBody is Map<String,dynamic>)) {
        throw Exception("Invalid JSON Body");
      }
      return TimWithPegawai.fromJson(jsonBody);
    } catch(err){
      throw Exception(err);
    }

  }

  Future<void> insert(Tim object) async {

  }
  Future<void> delete(dynamic id) async {

  }
  Future<Tim> update(dynamic id,Tim object) async {
    return object;
  }
}