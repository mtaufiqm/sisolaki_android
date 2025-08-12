import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/penilaian360/penilaian360_answers.dart';
import 'package:sisolaki/responses/penilaian360_submit_response.dart';

class Penilaian360AnswersRepo {
  final String submitAnswerUrl = "/api/eom_penilaian360/item/#1/submit";

  Future<Penilaian360SubmitResponse> submitAnswer(String penilaian360, List<Penilaian360Answers> listAnswers) async {
    var response = await InitRequest.post(this.submitAnswerUrl.replaceFirst("#1", penilaian360),listAnswers);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return Penilaian360SubmitResponse.fromJson(jsonBody);
  }
}