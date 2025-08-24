import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/repositories/postgres/tim_repo.dart';

class TimAdminBlocs {
  TimRepo timRepo = TimRepo();

  Future<List<Tim>> readAll() async {
    return this.timRepo.readAll();
  }
}