import 'package:flutter/material.dart';
import 'package:sisolaki/models/report/report.dart';
import 'package:sisolaki/repositories/postgres/report_repo.dart';

class AddReportBlocs {
  ReportRepo reportRepo = ReportRepo();
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  FocusNode titleFocus = FocusNode();
  FocusNode descFocus = FocusNode();

  Future<Report> insert(Report object) async {
    return this.reportRepo.create(object);
  }
}