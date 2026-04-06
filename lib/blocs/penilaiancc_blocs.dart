

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sisolaki/helper/init_request2.dart';

class PenilaianCcBlocs {

  ScrollController scrollController = ScrollController();

  Future<List<Map<String,dynamic>>> readAllMyPenilaianCC() async {
    try {
      var response = await InitRequest2.get("/api/penilaiancc/all/penilai");
      InitRequest2.handleError(response);
      var jsonBody = jsonDecode(response.body);
      if(!(jsonBody is List<dynamic>)){
        throw Exception("Invalid JSON Body");
      }
      return jsonBody.cast<Map<String,dynamic>>() as List<Map<String,dynamic>>;
    } catch(err){
      print(err);
      throw Exception("Error Occurred");
    }
  }
}