import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';

class EomPenilaian360Repo {

  final String readDetailsByPenilaianAndVoterUrl = "/api/eom_penilaian/item/#1/penilaian360/voter/username/#2";
  Future<List<EomPenilaian360Details>> readDetailsByPenilaianAndVoterUsername(String penilaian_uuid, String username) async {
    var response = await InitRequest.get(this.readDetailsByPenilaianAndVoterUrl.replaceFirst("#1", penilaian_uuid).replaceFirst("#2", username));
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);

    if(!(jsonBody is List<dynamic>)){
      throw Exception("Invalid JSON Body");
    }

    List<EomPenilaian360Details> lisObject = [];

    for(var item in jsonBody){
      EomPenilaian360Details object = EomPenilaian360Details.fromJson(item as Map<String,dynamic>);
      lisObject.add(object);
    }
    return lisObject;
  }
}