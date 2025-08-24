import 'package:sisolaki/models/eom/eom_data.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_data_repo.dart';

class EditCandidateDataBlocs {
  EomDataRepo dataRepo = EomDataRepo();

  Future<EomData> editData(String candidate, EomData data) async {
    return this.dataRepo.updateByCandidateUuid(candidate, data);
  }
}