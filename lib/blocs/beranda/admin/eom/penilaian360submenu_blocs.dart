import 'package:flutter/material.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/postgres/eom/penilaian360/eom_penilaian360_repo.dart';

class Penilaian360SubMenuBlocs{
  EomPenilaian360Repo eom360Repo = EomPenilaian360Repo();
  TextEditingController searchController = TextEditingController();
  FocusNode searchFocus = FocusNode();
  List<EomPenilaian360Grouped> list360 = [];
  List<EomPenilaian360Grouped> list360Viewed = [];
  List<bool> list360Status = [];
  P360Filter filter = P360Filter.ALL;

  Future<List<EomPenilaian360Grouped>> readByPenilaianGroupedByVoter(String penilaian) async {
    return this.eom360Repo.readByPenilaianGroupedByVoter(penilaian).then((el) {
      this.list360 = el;
      this.list360Viewed = this.list360;
      this.list360Status = this.list360.map((el2) {
        int total = el2.penilaian360.length;
        if(total == 0){
          return true;
        }
        int done = 0;
        el2.penilaian360.forEach((el3){
          if(el3.is_complete){
            done++;
          }
        });
        if(done < total){
          return false;
        }
        return true;
      }).toList();
      print(list360Status);
      return el;
    });
  }

  Future<List<EomPenilaian360Grouped>> filterData() async {
    try {
      String cleanedSearch = this.searchController.text.trim().toLowerCase();
      List<EomPenilaian360Grouped> filtered = [];
      if(this.filter == P360Filter.ALL){
        filtered = this.list360;
      }
      if(this.filter == P360Filter.COMPLETED){
        for(int counter = 0; counter < this.list360Status.length; counter++){
          if(this.list360Status.elementAt(counter) == true){
            filtered.add(this.list360.elementAt(counter));
          }
          continue;
        }
      }
      if(this.filter == P360Filter.NOT_COMPLETED){
        for(int counter = 0; counter < this.list360Status.length; counter++){
          if(this.list360Status.elementAt(counter) == false){
            filtered.add(this.list360.elementAt(counter));
          }
          continue;
        }
      }
      print("Search : ${cleanedSearch}");
      print("TOTAL 360 Filter ${filtered.length}");
      if(cleanedSearch.isEmpty){
        return filtered;
      }
      filtered = filtered.where((el) {
        Pegawai pegawai = Pegawai.fromJson(el.object);
        if(pegawai.fullname!.toLowerCase().contains(cleanedSearch) || pegawai!.fullname_with_title!.toLowerCase().contains(cleanedSearch)){
          return true;
        }
        return false;
      }).toList();
      print("TOTAL 360 Filter ${filtered.length}");
      return filtered;
    } catch(err){
      return this.list360;
    }
  }

  Future<Map<String,dynamic>> downloadExcelReport(String penilaian) async {
    return this.eom360Repo.downloadAllReportExcelByPenilaian(penilaian);
  }
}

enum P360Filter {
  ALL,
  NOT_COMPLETED,
  COMPLETED
}