import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/myrepository.dart';

class PegawaiPostgresRepo extends MyRepository<Pegawai>{
  final String urlReadByUsername = "/api/pegawai/username/";
  final String urlReadAll = "/api/pegawai";
  final String urlInsert = "/api/pegawai";
  final String urlReadByUuid = "/api/pegawai/";
  final String urlUpdate = "/api/pegawai/";
  final String urlDelete = "/api/pegawai/";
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


  //Future Implementations readPegawaiByStatus
}