import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/add_penilaian_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class AddPenilaian extends StatefulWidget {
  User authUser;
  Pegawai pegawai;

  AddPenilaian(this.authUser,this.pegawai);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return AddPenilaianState();
  }
}

class AddPenilaianState extends State<AddPenilaian> {
  TextEditingController dateController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  bool isSubmitLoading = false;
  late AddPenilaianBlocs blocs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.blocs = AddPenilaianBlocs();

  }


  Future<void> onClickAddButton() async {
    //verif data
    try {
      this.setState(() {
        this.isSubmitLoading = true;
      });
      var cleanDatePeriode = this.dateController.text.trim();
      var cleanStartDate = this.startDateController.text.trim();
      var cleanEndDate = this.endDateController.text.trim();
      if(cleanDatePeriode.isEmpty || cleanStartDate.isEmpty || cleanEndDate.isEmpty) {
        ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Pastikan Isian Seudah Terisi Semua",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
        this.setState(() {
          this.isSubmitLoading = false;
        });
        return;
      }
      EomPenilaian newInput = EomPenilaian(
        periode: cleanDatePeriode,
        start_date: cleanStartDate,
        end_date: cleanEndDate,
        status: 0
      );
      //if its clean, continue it
      await this.blocs.addPenilaian(newInput);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses Input Periode ${cleanDatePeriode}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      this.setState(() {
        this.isSubmitLoading = false;
      });
      this.context.pop(true);
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Terjadi Error ${err}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      this.setState(() {
        this.isSubmitLoading = false;
      });
      return;
    }
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue
              ),
              child: Center(
                  child: Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 10.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                    padding: EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                      color: Colors.white,
                                    ),
                                    child: RichText(
                                        text: TextSpan(
                                            text: "Bulan Periode Penilaian",
                                            style: TextStyle(fontSize: 13,color: Colors.black87)
                                        )
                                    )
                                ),
                              ]
                            ),
                            Row(
                                children: [
                                  Expanded(
                                      child: TextField(
                                        controller: this.dateController,
                                        decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.date_range,color: Colors.blue,size: 25.0),
                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(40.0),borderSide: BorderSide(color: Colors.white,width: 2.0)),
                                            fillColor: Colors.white,
                                            filled: true
                                        ),
                                        style: TextStyle(color: Colors.blue),
                                        readOnly: true,
                                      )
                                  ),
                                  SizedBox(width: 10.0),
                                  TextButton(
                                      onPressed: () async {
                                        // var selectedDate = await showDatePicker(
                                        //     context: ctx,
                                        //     firstDate: DateTime.now().subtract(Duration(days: 365)),
                                        //     lastDate: DateTime.now().add(Duration(days: 365)),
                                        //     initialDatePickerMode: DatePickerMode.year
                                        // );
                                        var selectedDate = await showMonthPicker(
                                            context: context,
                                            firstDate: DateTime.now().subtract(Duration(days: 365)),
                                            lastDate: DateTime.now().add(Duration(days: 365))
                                        );
                                        if(selectedDate == null){
                                          return;
                                        }
                                        this.setState(() {
                                          this.dateController.text = DateFormat("yyyy-MM").format(selectedDate!);
                                        });
                                      },
                                      child: Text("Pilih Bulan",style: TextStyle(color: Colors.blue)),
                                      style: TextButton.styleFrom(backgroundColor: Colors.white),
                                  )
                                ]
                            ),
                            SizedBox(height: 10.0),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                      padding: EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.white,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Tanggal Mulai Penilaian",
                                              style: TextStyle(fontSize: 13,color: Colors.black87)
                                          )
                                      )
                                  ),
                                ]
                            ),
                            Row(
                              children: [
                                Expanded(
                                    child: TextField(
                                      controller: this.startDateController,
                                      decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.date_range,color: Colors.blue,size: 25.0),
                                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(40.0),borderSide: BorderSide(color: Colors.white,width: 2.0)),
                                          fillColor: Colors.white,
                                          filled: true
                                      ),
                                      style: TextStyle(color: Colors.blue),
                                      readOnly: true,
                                    )
                                ),
                                SizedBox(width: 10.0),
                                TextButton(
                                  onPressed: () async {
                                    // var selectedDate = await showDatePicker(
                                    //     context: ctx,
                                    //     firstDate: DateTime.now().subtract(Duration(days: 365)),
                                    //     lastDate: DateTime.now().add(Duration(days: 365)),
                                    //     initialDatePickerMode: DatePickerMode.year
                                    // );
                                    var selectedDate = await showDatePicker(
                                        context: context,
                                        firstDate: DateTime.now().subtract(Duration(days: 365)),
                                        lastDate: DateTime.now().add(Duration(days: 365))
                                    );
                                    if(selectedDate == null){
                                      return;
                                    }
                                    this.setState(() {
                                      this.startDateController.text = DateFormat("yyyy-MM-dd").format(selectedDate!);
                                    });
                                  },
                                  child: Text("Pilih Tanggal",style: TextStyle(color: Colors.blue)),
                                  style: TextButton.styleFrom(backgroundColor: Colors.white),
                                )
                              ]
                            ),
                            SizedBox(height: 10.0),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                      padding: EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.white,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Tanggal Akhir Penilaian",
                                              style: TextStyle(fontSize: 13,color: Colors.black87)
                                          )
                                      )
                                  ),
                                ]
                            ),
                            Row(
                                children: [
                                  Expanded(
                                      child: TextField(
                                        controller: this.endDateController,
                                        decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.date_range,color: Colors.blue,size: 25.0),
                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(40.0),borderSide: BorderSide(color: Colors.white,width: 2.0)),
                                            fillColor: Colors.white,
                                            filled: true
                                        ),
                                        style: TextStyle(color: Colors.blue),
                                        readOnly: true,
                                      )
                                  ),
                                  SizedBox(width: 10.0),
                                  TextButton(
                                    onPressed: () async {
                                      // var selectedDate = await showDatePicker(
                                      //     context: ctx,
                                      //     firstDate: DateTime.now().subtract(Duration(days: 365)),
                                      //     lastDate: DateTime.now().add(Duration(days: 365)),
                                      //     initialDatePickerMode: DatePickerMode.year
                                      // );
                                      var selectedDate = await showDatePicker(
                                          context: context,
                                          firstDate: DateTime.now().subtract(Duration(days: 365)),
                                          lastDate: DateTime.now().add(Duration(days: 365))
                                      );
                                      if(selectedDate == null){
                                        return;
                                      }
                                      this.setState(() {
                                        this.endDateController.text = DateFormat("yyyy-MM-dd").format(selectedDate!);
                                      });
                                    },
                                    child: Text("Pilih Tanggal",style: TextStyle(color: Colors.blue)),
                                    style: TextButton.styleFrom(backgroundColor: Colors.white),
                                  )
                                ]
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                this.isSubmitLoading?IconButton(
                                    onPressed: null,
                                    icon: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0)
                                ):
                                TextButton.icon(
                                  onPressed: () async {
                                    await this.onClickAddButton();
                                  },
                                  label: Text("Tambah",style: TextStyle(color: Colors.blue)),
                                  icon: Icon(Icons.send,color: Colors.blue),
                                  style: TextButton.styleFrom(backgroundColor: Colors.white),
                                )
                              ]
                            )
                          ]
                      )
                  )
              )
            )
        )
    );
  }
}