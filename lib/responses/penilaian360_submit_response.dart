import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/eom/penilaian360/penilaian360_answers.dart';

class Penilaian360SubmitResponse {
  EomPenilaian360 penilaian360;
  List<Penilaian360Answers> answers;
  Penilaian360SubmitResponse({
    required this.penilaian360,
    required this.answers,
  });

  Penilaian360SubmitResponse copyWith({
    EomPenilaian360? penilaian360,
    List<Penilaian360Answers>? answers,
  }) {
    return Penilaian360SubmitResponse(
      penilaian360: penilaian360 ?? this.penilaian360,
      answers: answers ?? this.answers,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'penilaian360': penilaian360.toJson(),
      'answers': answers.map((x) => x.toJson()).toList(),
    };
  }

  factory Penilaian360SubmitResponse.fromJson(Map<String, dynamic> map) {
    return Penilaian360SubmitResponse(
      penilaian360: EomPenilaian360.fromJson(map['penilaian360'] as Map<String,dynamic>),
      answers: List<Penilaian360Answers>.from((map['answers'] as List<dynamic>).map<Penilaian360Answers>((x) => Penilaian360Answers.fromJson(x as Map<String,dynamic>))),
    );
  }

  @override
  String toString() => 'Penilaian360SubmitResponse(penilaian360: $penilaian360, answers: $answers)';

  @override
  int get hashCode => penilaian360.hashCode ^ answers.hashCode;
}
