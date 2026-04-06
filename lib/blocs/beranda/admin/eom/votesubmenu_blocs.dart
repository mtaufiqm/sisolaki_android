import 'package:flutter/material.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_vote_repo.dart';

class VoteSubMenuBlocs {
  EomVoteRepo voteRepo = EomVoteRepo();
  TextEditingController searchController = TextEditingController();
  FocusNode searchNode = FocusNode();
  List<EomVoteDetails> allVote = [];
  List<EomVoteDetails> viewedVote = [];
  VoteFilter voteFilter = VoteFilter.ALL;

  Future<List<EomVoteDetails>> readDetailsByPenilaian(String penilaian) async {
    return this.voteRepo.readDetailsByPenilaian(penilaian).then((val){
      this.allVote = val;
      this.viewedVote = this.allVote;
      return val;
    });
  }

  Future<List<EomVoteDetails>> filterData() async {
    List<EomVoteDetails> filtered = [];
    String cleanedSearch = this.searchController.text.trim().toLowerCase();
    if(this.voteFilter == VoteFilter.ALL){
      filtered = this.allVote;
    }
    if(this.voteFilter == VoteFilter.NOT_COMPLETED){
      filtered = this.allVote.where((el) {
        if(!el.is_complete) {
          return true;
        }
        return false;
      }).toList();
    }
    if(this.voteFilter == VoteFilter.COMPLETED) {
      filtered = this.allVote.where((el) {
        if(el.is_complete){
          return true;
        }
        return false;
      }).toList();
    }
    if(cleanedSearch.isEmpty){
      return filtered;
    }
    filtered = filtered.where((el) {
      if(el.voter!.fullname!.toLowerCase().contains(cleanedSearch) || el.voter!.fullname_with_title!.toLowerCase().contains(cleanedSearch)){
        return true;
      }
      return false;
    }).toList();
    return filtered;
  }

  Future<Map<String,dynamic>> downloadExcelReport(String penilaian) async {
    return this.voteRepo.downloadAllReportExcelByPenilaian(penilaian);
  }
}

enum VoteFilter{
  ALL,
  NOT_COMPLETED,
  COMPLETED
}