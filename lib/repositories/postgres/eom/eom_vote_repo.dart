import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';

class EomVoteRepo {
  final String readDetailsByPenilaianAndVoterUrl = "/api/eom_penilaian/item/#1/vote/voter/username/#2";
  final String updateByPenilaianAndVoterUrl = "/api/eom_penilaian/item/#1/vote/voter/username/#2";

  final String readDetailsByPenilaianUrl = "/api/eom_penilaian/item/#1/vote";
  final String downloadAllReportExcelByPenilaianUrl = "/api/eom_penilaian/item/#1/vote/all/export/excel";


  Future<EomVoteDetails> readDetailsByPenilaianAndVoterUsername(String penilaian_uuid, String username) async {
    var response = await InitRequest.get(this.readDetailsByPenilaianAndVoterUrl.replaceFirst("#1", penilaian_uuid).replaceFirst("#2", username));
    InitRequest.handleError(response);

    var jsonBody = jsonDecode(response.body);

    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }

    return EomVoteDetails.fromJson(jsonBody);
  }

  Future<List<EomVoteDetails>> readDetailsByPenilaian(String penilaian) async {
    var response = await InitRequest.get(this.readDetailsByPenilaianUrl.replaceFirst("#1", penilaian));
    InitRequest.handleError(response);

    try {
      var jsonBody = jsonDecode(response.body);

      if(!(jsonBody is List<dynamic>)){
        throw Exception("Invalid JSON Body");
      }

      return jsonBody.map((el) {
        var itemMap = el as Map<String,dynamic>;
        return EomVoteDetails.fromJson(itemMap);
      }).toList();

    } catch(err){
      throw Exception("${err}");
    }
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

  Future<Map<String,dynamic>> downloadAllReportExcelByPenilaian(String penilaian) async {
    var response = await InitRequest.get(this.downloadAllReportExcelByPenilaianUrl.replaceFirst("#1", penilaian));
    InitRequest.handleError(response);
    var bytesResponse = response.bodyBytes;
    var currenttime = DateTimeHelper.getDateTimeMakkassarTime();
    String current_yyyymmdd = DateFormat("yyyyMMdd").format(currenttime);
    return {
      "bytes":bytesResponse,
      "filename":"VoteSisolaki_${current_yyyymmdd}.xlsx"
    };
  }


// Future<T> read(dynamic id);
// Future<void> insert(T object);
// Future<void> delete(dynamic id);
// Future<T> update(dynamic id,T object);
}