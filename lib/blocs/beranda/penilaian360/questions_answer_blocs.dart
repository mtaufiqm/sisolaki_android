import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/eom/penilaian360/penilaian360_answers.dart';
import 'package:sisolaki/repositories/postgres/eom/penilaian360/penilaian360_answers_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/penilaian360/penilaian360_questions_repo.dart';
import 'package:sisolaki/responses/penilaian360_submit_response.dart';

class QuesionsAnswerBlocs {
   Penilaian360QuestionsRepo questionsRepo = Penilaian360QuestionsRepo();
   Penilaian360AnswersRepo answersRepo = Penilaian360AnswersRepo();

   Future<Penilaian360WithQuestions> getQuestionsAnswerByPenilaian360Uuid(String uuid) async {
     return this.questionsRepo.readQuestionsAnswerByPenilaian360Uuid(uuid);
   }

   Future<Penilaian360SubmitResponse> submitAnswers(String penilaian360, List<Penilaian360Answers> answers) async {
     return this.answersRepo.submitAnswer(penilaian360, answers);
   }
}