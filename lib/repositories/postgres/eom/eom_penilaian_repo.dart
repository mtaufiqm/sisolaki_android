import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';

class EomPenilaianRepo {
  final String readAllPenilaian = "/api/eom_penilaian";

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

  // Future<T> read(dynamic id);
  // Future<void> insert(T object);
  // Future<void> delete(dynamic id);
  // Future<T> update(dynamic id,T object);
}