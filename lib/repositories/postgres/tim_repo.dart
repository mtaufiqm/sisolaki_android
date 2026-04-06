import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/models/pegawai/tim_pegawai.dart';

class TimRepo {
  final String readAllUrl = "/api/tim";
  final String insertUrl = "/api/tim";
  final String readDetailsByUuidUrl = "/api/tim/item/#1";
  final String insertTimSpesificToSpesificPegawaiUrl = "/api/pegawai/item/#1/tim";
  final String deteleTimToSpesificPegawaiUrl = "/api/pegawai/item/#1/tim";
  final String deleteSpesificTimAndPegawaiUrl = "/api/tim/item/#1/pegawai/#2";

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

  Future<void> delete(dynamic id) async {
  }
  Future<Tim> update(dynamic id,Tim object) async {
    return object;
  }

  Future<void> insertTimToSpesificPegawai(String pegawai, TimPegawaiDTO tim) async {
    var response = await InitRequest.post(this.insertTimSpesificToSpesificPegawaiUrl.replaceFirst("#1", pegawai),tim);
    InitRequest.handleError(response);
    try {
    } catch(err){
      throw Exception(err);
    }
  }

  Future<void> deleteTimToSpesificPegawai(String pegawai) async {
    var response = await InitRequest.delete(this.deteleTimToSpesificPegawaiUrl.replaceFirst("#1", pegawai));
    InitRequest.handleError(response);
    try {
      return;
    } catch(err){
      throw Exception(err);
    }
  }

  Future<void> deleteSpesificTimAndPegawai(String tim, String pegawai) async {
    var response = await InitRequest.delete(this.deleteSpesificTimAndPegawaiUrl.replaceFirst("#1", tim).replaceFirst("#2", pegawai));
    InitRequest.handleError(response);
    try {
      return;
    } catch(err){
      throw Exception(err);
    }
  }

  Future<Tim> insert(Tim newTim) async {
    var response = await InitRequest.post(this.insertUrl,newTim);
    InitRequest.handleError(response);
    try {
      var jsonBody = jsonDecode(response.body);
      if(!(jsonBody is Map<String,dynamic>)){
        throw Exception("Invalid JSON Body");
      }
      return Tim.fromJson(jsonBody as Map<String,dynamic>);
    } catch(err){
      throw Exception(err);
    }
  }
}