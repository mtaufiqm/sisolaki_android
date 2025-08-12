import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';

class Penilaian360QuestionsRepo {
  final String readQuestionsAnswerByPenilaian360UuidUrl = "/api/eom_penilaian360/item/#1/questions_with_answer";

  Future<Penilaian360WithQuestions> readQuestionsAnswerByPenilaian360Uuid(String uuid) async {
    var response = await InitRequest.get(this.readQuestionsAnswerByPenilaian360UuidUrl.replaceFirst("#1", uuid));
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)) {
      throw Exception("Error Occured");
    }
    return Penilaian360WithQuestions.fromJson(jsonBody as Map<String,dynamic>);

  }
}