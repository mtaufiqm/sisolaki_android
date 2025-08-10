import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';

class EomCandidateRepo {
  String readAllDetailsByPenilaianUrl = "/api/eom_penilaian/item/#1/candidate/all";


  Future<List<EomCandidateDetails>> readAllDetailsByPenilaian(dynamic penilaian_uuid) async {
    var response = await InitRequest.get(this.readAllDetailsByPenilaianUrl.replaceFirst("#1", penilaian_uuid as String));
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is List<dynamic>)){
      throw Exception("Invalid JSON Body");
    }

    List<EomCandidateDetails> listObject = [];
    for(var item in jsonBody){
      var object = EomCandidateDetails.fromJson(item as Map<String,dynamic>);
      listObject.add(object);
    }

    return listObject;
  }
}