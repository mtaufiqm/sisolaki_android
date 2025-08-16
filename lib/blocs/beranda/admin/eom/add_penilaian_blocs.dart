import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_penilaian_repo.dart';

class AddPenilaianBlocs {
  EomPenilaianRepo penilaianRepo = EomPenilaianRepo();

  Future<EomPenilaian> addPenilaian(EomPenilaian inputItem) async {
    return this.penilaianRepo.insert(inputItem);
  }
}