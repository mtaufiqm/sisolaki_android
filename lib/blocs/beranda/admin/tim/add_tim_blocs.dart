import 'package:flutter/material.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/repositories/postgres/tim_repo.dart';

class AddTimBlocs {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TimRepo timRepo = TimRepo();
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  FocusNode titleFocus = FocusNode();
  FocusNode descFocus = FocusNode();


  Future<Tim> insertTim(Tim newTim) async {
    return this.timRepo.insert(newTim);
  }
}