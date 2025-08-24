import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/report/report.dart';

class ReportRepo {
  final String readAllUrl = "/api/report";
  final String getByUuidUrl = "/api/report/#1";
  final String createUrl = "/api/report";

  Future<List<Report>> readAll() async {
    var response = await InitRequest.get(this.readAllUrl);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is List<dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return (jsonBody as List<dynamic>).map((el) {
      return Report.fromJson(el as Map<String,dynamic>);
    }).toList();
  }

  Future<void> delete(String username) async {
    //no implementations for now
  }

  Future<Report> create(Report input) async {
    var response = await InitRequest.post(this.createUrl, input);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return Report.fromJson(jsonBody as Map<String,dynamic>);
  }
}