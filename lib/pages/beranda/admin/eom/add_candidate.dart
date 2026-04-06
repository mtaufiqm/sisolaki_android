import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/add_candidate_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_data.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';

class AddCandidate extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;

  AddCandidate(this.authUser,this.pegawai,this.penilaian);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return AddCandidateState();
  }
}

class AddCandidateState extends State<AddCandidate> {
  late AddCandidateBlocs blocs;
  late Future<List<Tim>> listTim;
  late Future<TimWithPegawai> listPegawai;
  String? selectedTim;
  String? selectedPegawai;

  @override
  void initState() {
    super.initState();
    this.blocs = AddCandidateBlocs();
    this.listTim = this.blocs.getAll();
  }

  Future<void> onClickTambahButton() async {
    if(selectedTim == null){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Anda Belum Memilih Tim",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }

    if(selectedPegawai == null){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Anda Belum Memilih Pegawai",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }

    double? kjkValue = double.tryParse(this.blocs.kjk.text.trim());
    double? ckpValue = double.tryParse(this.blocs.ckp.text.trim());

    if(kjkValue == null){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("KJK tidak dapat kosong",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
    if(ckpValue == null){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("CKP tidak dapat kosong",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }


    EomCandidateWithData newCandidate = EomCandidateWithData(
        penilaian: this.widget.penilaian.uuid!,
        order: 0,
        tim: this.selectedTim!,
        pegawai: this.selectedPegawai!
    );
    newCandidate.data = EomData(
        candidate: "",
        kjk: kjkValue!,
        vote: 0,
        ckp: ckpValue!,
        created_at: "",
        last_updated: ""
    );

    try {
      var result = await this.blocs.createCandidate(this.widget.penilaian.uuid!, newCandidate);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses Menambahkan Kandidat",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      this.context.pop(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal menambahkan Kandidat",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Widget showPegawaiDropdown() {
    if(this.selectedTim == null){
      return SizedBox();
    }
    this.listPegawai = this.blocs.getTimWithPegawai(this.selectedTim!);
    return FutureBuilder<TimWithPegawai>(
        future: this.listPegawai,
        builder: (ctx,snapshot) {
          if(snapshot.hasError) {
            return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Terjadi Kesalahan")
                ]
            );
          }
          if(snapshot.connectionState == ConnectionState.waiting || snapshot.data == null) {
            return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0)
                ]
            );
          }
          var data = snapshot.data!;
          return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButton(
                    value: this.selectedPegawai,
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    focusColor: Colors.blue,
                    icon: Icon(Icons.arrow_drop_down),
                    hint: Text("Pilih Pegawai"),
                    items: data.pegawai.map((el){
                      return DropdownMenuItem(
                          value: el.pegawai?.uuid,
                          child: Text("${el.pegawai?.fullname}")
                      );
                    }).toList(),
                    onChanged: (value) async {
                      if(value == null){
                        return;
                      }
                      this.setState(() {
                        this.selectedPegawai = value;
                      });
                    }
                )
              ]
          );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
          child: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Card(
                    elevation: 10.0,
                    shadowColor: Colors.black87,
                    child: Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Column(
                            children: [
                              SizedBox(height: 15.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  RichText(
                                      text: TextSpan(
                                        text: "Tambah Kandidat",
                                        style: TextStyle(color: Colors.black87,fontSize: 17.0)
                                      )
                                  )
                                ]
                              ),
                              SizedBox(height: 10.0),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        padding: const EdgeInsets.all(5.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                          color: Colors.blue,
                                        ),
                                        child: RichText(
                                            text: const TextSpan(
                                                text: "Pilih Tim",
                                                style: TextStyle(fontSize: 15,color: Colors.white)
                                            )
                                        )
                                    )
                                  ]
                              ),
                              SizedBox(height: 5.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  FutureBuilder<List<Tim>>(
                                      future: this.listTim,
                                      builder: (ctx,snapshot) {
                                        if(snapshot.hasError) {
                                          return Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text("Terjadi Kesalahan")
                                              ]
                                          );
                                        }
                                        if(snapshot.connectionState == ConnectionState.waiting || snapshot.data == null) {
                                          return Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0)
                                              ]
                                          );
                                        }
                                        var data = snapshot.data!;
                                        return Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              DropdownButton(
                                                  value: this.selectedTim,
                                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                                  focusColor: Colors.blue,
                                                  icon: Icon(Icons.arrow_drop_down),
                                                  hint: Text("Pilih Tim",style: TextStyle(color: Colors.black87)),
                                                  items: data.map((el){
                                                    return DropdownMenuItem(
                                                        onTap: () {

                                                        },
                                                        value: el.uuid!,
                                                        child: Text("${el.title}")
                                                    );
                                                  }).toList(),
                                                  onChanged: (value) async {
                                                    if(value == null){
                                                      return;
                                                    }
                                                    this.setState(() {
                                                      this.selectedTim = value;
                                                    });
                                                  }
                                              )
                                            ]
                                        );
                                      }
                                  )
                                ],
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        padding: const EdgeInsets.all(5.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                          color: Colors.blue,
                                        ),
                                        child: RichText(
                                            text: const TextSpan(
                                                text: "Pilih Pegawai",
                                                style: TextStyle(fontSize: 15,color: Colors.white)
                                            )
                                        )
                                    )
                                  ]
                              ),
                              SizedBox(height: 5.0),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    this.showPegawaiDropdown()
                                  ]
                              ),
                              SizedBox(height: 30.0),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: const TextSpan(
                                              text: "Input KJK",
                                              style: TextStyle(fontSize: 15,color: Colors.white)
                                          )
                                      )
                                  ),
                                  SizedBox(height: 7.0),
                                  TextField(
                                    controller: this.blocs.kjk,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(15.0))
                                      ),
                                      prefixIcon: Icon(Icons.numbers)
                                    ),
                                    style: TextStyle(fontSize: 15.0,color: Colors.black87),
                                  ),
                                  SizedBox(
                                    height: 10.0,
                                  ),
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: const TextSpan(
                                              text: "Input CKP",
                                              style: TextStyle(fontSize: 15,color: Colors.white)
                                          )
                                      )
                                  ),
                                  SizedBox(height: 7.0),
                                  TextField(
                                    controller: this.blocs.ckp,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.numbers)
                                    ),
                                    style: TextStyle(fontSize: 15.0,color: Colors.black87),
                                  ),
                                ]
                              ),
                              SizedBox(height: 15.0),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    TextButton.icon(
                                        onPressed: () async {
                                          await onClickTambahButton();
                                        },
                                        label: Text("Tambah",style: TextStyle(color: Colors.white)),
                                        style: TextButton.styleFrom(backgroundColor: Colors.black87),
                                        icon: Icon(Icons.add,color: Colors.white,),
                                    )
                                  ]
                              )
                            ]
                        )
                    ),
                  )
              )
          )
      ),
    );
  }
}