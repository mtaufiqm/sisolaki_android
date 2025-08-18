import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';

class EomPenilaianRepo {
  final String readAllPenilaian = "/api/eom_penilaian";
  final String addPenilaianUrl = "/api/eom_penilaian";
  final String deletePenilaianUrl = "/api/eom_penilaian/item/#1";
  final String startPenilaianUrl = "/api/eom_penilaian/item/#1/start";

  Future<List<EomPenilaian>> readAll() async {
    var response = await InitRequest.get(this.readAllPenilaian);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is List<dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    List<EomPenilaian> listObject = [];
    for(var item in jsonBody){
      listObject.add(EomPenilaian.fromJson(item as Map<String,dynamic>));
    }
    return listObject;
  }

  Future<EomPenilaian> insert(EomPenilaian penilaian) async {
    var response = await InitRequest.post(this.addPenilaianUrl,penilaian);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return EomPenilaian.fromJson(jsonBody);
  }

  Future<void> delete(String uuid) async {
    var response = await InitRequest.delete(this.deletePenilaianUrl.replaceFirst("#1", uuid));
    InitRequest.handleError(response);
    return;
  }

  Future<EomPenilaian> start(String uuid) async {
    var response = await InitRequest.post(this.startPenilaianUrl.replaceFirst("#1", uuid),{});
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return EomPenilaian.fromJson(jsonBody);
  }

  // Future<T> read(dynamic id);
  // Future<void> insert(T object);
  // Future<void> delete(dynamic id);
  // Future<T> update(dynamic id,T object);
}