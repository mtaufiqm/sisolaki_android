import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';

class EomCandidateRepo {
  String readAllDetailsByPenilaianUrl = "/api/eom_penilaian/item/#1/candidate/all";
  String createByPenilaianUrl = "/api/eom_penilaian/item/#1/candidate";
  String deleteByUuidUrl = "/api/eom_candidate/item/#1";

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

  Future<EomCandidateWithData> create(String penilaian, EomCandidateWithData input) async {
    var response = await InitRequest.post(this.createByPenilaianUrl.replaceFirst("#1", penilaian), input);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return EomCandidateWithData.fromJson(jsonBody as Map<String,dynamic>);
  }

  Future<void> delete(String candidate_uuid) async {
    var response = await InitRequest.delete(this.deleteByUuidUrl.replaceFirst("#1", candidate_uuid));
    InitRequest.handleError(response);
    return;
  }

}