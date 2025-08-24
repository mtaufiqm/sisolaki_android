import 'package:sisolaki/models/report/report.dart';
import 'package:sisolaki/repositories/postgres/report_repo.dart';

class ReportAdminBlocs {
  ReportRepo reportRepo = ReportRepo();


  Future<List<Report>> readAll() async {
    return this.reportRepo.readAll();
  }
}