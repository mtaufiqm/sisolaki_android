import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';

class EomVoteRepo {
  final String readDetailsByPenilaianAndVoterUrl = "/api/eom_penilaian/item/#1/vote/voter/username/#2";
  final String updateByPenilaianAndVoterUrl = "/api/eom_penilaian/item/#1/vote/voter/username/#2";

  Future<EomVoteDetails> readDetailsByPenilaianAndVoterUsername(String penilaian_uuid, String username) async {
    var response = await InitRequest.get(this.readDetailsByPenilaianAndVoterUrl.replaceFirst("#1", penilaian_uuid).replaceFirst("#2", username));
    InitRequest.handleError(response);

    var jsonBody = jsonDecode(response.body);

    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }

    return EomVoteDetails.fromJson(jsonBody);
  }

  Future<EomVote> updateByPenilaianAndVoterUsername(String penilaian_uuid, String username, EomVote vote) async {
    var response = await InitRequest.post(this.readDetailsByPenilaianAndVoterUrl.replaceFirst("#1", penilaian_uuid).replaceFirst("#2", username),vote);
    InitRequest.handleError(response);

    var jsonBody = jsonDecode(response.body);

    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return EomVote.fromJson(jsonBody);
  }


// Future<T> read(dynamic id);
// Future<void> insert(T object);
// Future<void> delete(dynamic id);
// Future<T> update(dynamic id,T object);
}