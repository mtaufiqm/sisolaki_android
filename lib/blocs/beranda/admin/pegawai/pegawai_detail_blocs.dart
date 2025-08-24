import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/models/pegawai/tim_pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';
import 'package:sisolaki/repositories/postgres/tim_repo.dart';

class PegawaiDetailBlocs {
  PegawaiPostgresRepo pegawaiRepo = PegawaiPostgresRepo();
  TimRepo timRepo = TimRepo();

  Future<List<TimPegawai>> getTimByPegawaiUuid(String pegawai) async {
    return this.pegawaiRepo.getTimPegawaiByPegawaiUuid(pegawai);
  }

  Future<List<Tim>> getAllTim() async {
    return this.timRepo.readAll();
  }

  Future<void> insertTimSpesificPegawai(TimPegawaiDTO newTim) async {
    return this.timRepo.insertTimToSpesificPegawai(newTim.pegawai, newTim);
  }

  Future<void> deleteTimSpesificPegawai(String pegawai) async {
    return this.timRepo.deleteTimToSpesificPegawai(pegawai);
  }
}