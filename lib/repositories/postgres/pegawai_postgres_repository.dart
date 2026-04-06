import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim_pegawai.dart';
import 'package:sisolaki/repositories/myrepository.dart';

class PegawaiPostgresRepo extends MyRepository<Pegawai>{
  final String urlReadByUsername = "/api/pegawai/username/";
  final String urlReadAll = "/api/pegawai";
  final String urlReadAllByStatus = "/api/pegawai/all/status/#1";
  final String urlInsert = "/api/pegawai";
  final String urlReadByUuid = "/api/pegawai/";
  final String urlUpdate = "/api/pegawai/";
  final String urlDelete = "/api/pegawai/";
  final String urlCreateWithUserAndRole = "/api/pegawai";
  final String urlUpdateStatusPegawaiByUuid = "/api/pegawai/item/#1/status";
  final String urlGetPegawaiTimByPegawaiUuid = "/api/pegawai/item/#1/tim";

  @override
  Future<List<Pegawai>> readAll() async {
    var response = await InitRequest.get(this.urlReadAll);
    InitRequest.handleError(response);
    var encodedBody = jsonDecode(response.body);
    if(!(encodedBody is List)){
      throw Exception("Invalid Response Body");
    }

    List<Pegawai> listObjects = [];
    for(var item in encodedBody){
      try{
        print("item : ${item}");
        Pegawai pegawai = Pegawai.fromJson(item as Map<String,dynamic>);
        listObjects.add(pegawai);
      } catch(e){
        print(e);
        continue;
      }
    }
    return listObjects;
  }

  Future<List<Pegawai>> readAllByStatus(int status) async {
    var response = await InitRequest.get(this.urlReadAllByStatus.replaceFirst("#1", status.toString()));
    InitRequest.handleError(response);
    var encodedBody = jsonDecode(response.body);
    if(!(encodedBody is List)){
      throw Exception("Invalid Response Body");
    }

    List<Pegawai> listObjects = [];
    for(var item in encodedBody){
      try{
        print("item : ${item}");
        Pegawai pegawai = Pegawai.fromJson(item as Map<String,dynamic>);
        listObjects.add(pegawai);
      } catch(e){
        print(e);
        continue;
      }
    }
    return listObjects;
  }


  //read_by_uui
  @override
  Future<Pegawai> read(dynamic id) async {
    var response = await InitRequest.get(this.urlReadByUuid+""+(id as String));
    InitRequest.handleError(response);
    var decodedBody = jsonDecode(response.body);
    if(!(decodedBody is Map<String,dynamic>)){
      throw Exception("Invalid Response Body");
    }
    try{
      Pegawai pegawai = Pegawai.fromJson(decodedBody);
      return pegawai;
    } catch(e){
      print(e);
      throw Exception("Error Parse Response");
    }

  }

  @override
  Future<void> insert(Pegawai object) async {
    var response = await InitRequest.post(this.urlInsert, object.toJson());
    InitRequest.handleError(response);
    //if there is no error, just return;
    return;
  }

  @override
  Future<void> delete(dynamic id) async {
    var response = await InitRequest.delete(urlDelete+""+id as String);
    InitRequest.handleError(response);
    //if there is no error;
    //just return;
    return;
  }


  //this update using pegawai uuid
  @override
  Future<Pegawai> update(dynamic id,Pegawai object) async {
    var response = await InitRequest.post(urlUpdate+""+id as String,object.toJson());
    InitRequest.handleError(response);
    var decodedBody = jsonDecode(response.body);
    if(!(decodedBody is Map<String,dynamic>)){
      throw Exception("Error Invalid Response");
    }
    return Pegawai.fromJson(decodedBody);
  }

  Future<Pegawai> readByUsername(dynamic username) async {
    var response = await InitRequest.get(this.urlReadByUsername+""+(username as String));
    InitRequest.handleError(response);
    var decodedBody = jsonDecode(response.body);
    if(!(decodedBody is Map<String,dynamic>)){
      throw Exception("Invalid Response Body");
    }
    try{
      Pegawai pegawai = Pegawai.fromJson(decodedBody);
      return pegawai;
    } catch(e){
      print(e);
      throw Exception("Error Parse Response");
    }
  }

  Future<Pegawai> setStatusPegawaiByUuid(String uuid, int status) async {
    var response = await InitRequest.post(this.urlUpdateStatusPegawaiByUuid.replaceFirst("#1", uuid), {
      "status_pegawai":status
    });
    print("CALLED");
    InitRequest.handleError(response);
    try {
      var jsonBody = jsonDecode(response.body);
      if(!(jsonBody is Map<String,dynamic>)){
        throw Exception("Invalid JSON Body");
      }
      return Pegawai.fromJson(jsonBody);
    } catch(err){
      throw Exception("${err}");
    }
  }

  Future<List<TimPegawai>> getTimPegawaiByPegawaiUuid(String pegawai) async {
    var response = await InitRequest.get(this.urlGetPegawaiTimByPegawaiUuid.replaceFirst("#1", pegawai));
    InitRequest.handleError(response);
    try {
      var jsonBody = jsonDecode(response.body);
      if(!(jsonBody is List<dynamic>)){
        throw Exception("Invalid JSON Body");
      }
      return jsonBody.map((el) {
        var itemMap = el as Map<String,dynamic>;
        return TimPegawai.fromJson(itemMap);
      }).toList();
    } catch(err){
      throw Exception("${err}");
    }
  }

  Future<Pegawai> createWithUserAndRole(Pegawai pegawai) async {
    var response = await InitRequest.post(this.urlCreateWithUserAndRole,pegawai);
    InitRequest.handleError(response);
    try {
      var jsonBody = jsonDecode(response.body);
      if(!(jsonBody is Map<String,dynamic>)){
        throw Exception("Invalid JSON Body");
      }
      return Pegawai.fromJson(jsonBody as Map<String,dynamic>);
    } catch(err){
      throw Exception("${err}");
    }
  }


  //Future Implementations readPegawaiByStatus
}