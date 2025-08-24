import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/repositories/postgres/eom/penilaian360/eom_penilaian360_repo.dart';

class Penilaian360SubMenuBlocs{
  EomPenilaian360Repo eom360Repo = EomPenilaian360Repo();

  Future<List<EomPenilaian360Grouped>> readByPenilaianGroupedByVoter(String penilaian) async {
    return this.eom360Repo.readByPenilaianGroupedByVoter(penilaian);
  }
}