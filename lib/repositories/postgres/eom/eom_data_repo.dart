import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_data.dart';

class EomDataRepo {
  final String getByCandidateUuidUrl = "/api/eom_candidate/item/#1/data";
  final String updateByCandidateUuidUrl = "/api/eom_candidate/item/#1/data";

  Future<EomData> getByCandidateUuid(String candidate_uuid) async {
    var response = await InitRequest.get(this.getByCandidateUuidUrl.replaceFirst("#1", candidate_uuid));
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }

    return EomData.fromJson(jsonBody as Map<String,dynamic>);
  }

  Future<EomData> updateByCandidateUuid(String candidate, EomData data) async {
    var response = await InitRequest.post(this.updateByCandidateUuidUrl.replaceFirst("#1", candidate),data);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return EomData.fromJson(jsonBody as Map<String,dynamic>);
  }
}