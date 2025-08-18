import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';

class AddPegawaiBlocs {
  PegawaiPostgresRepo pegawaiRepo = PegawaiPostgresRepo();

  Future<Pegawai> createPegawaiWithUserAndRole(Pegawai pegawai) async {
    return this.pegawaiRepo.createWithUserAndRole(pegawai);
  }
}