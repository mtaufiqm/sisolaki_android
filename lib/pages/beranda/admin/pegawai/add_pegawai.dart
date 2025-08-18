import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/pegawai/add_pegawai_blocs.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class AddPegawai extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return AddPegawaiState();
  }
}

class AddPegawaiState extends State<AddPegawai> {
  late AddPegawaiBlocs blocs;

  GlobalKey<FormState> formState = GlobalKey<FormState>();

  TextEditingController fullname = TextEditingController();
  TextEditingController fullname_with_title = TextEditingController();
  TextEditingController nip = TextEditingController();
  TextEditingController nip_bps = TextEditingController();
  TextEditingController nickname = TextEditingController();
  TextEditingController nomor_hp = TextEditingController();
  TextEditingController email_bps = TextEditingController();

  FocusNode fullname_focus = FocusNode();
  FocusNode fullname_with_title_focus = FocusNode();
  FocusNode nip_focus = FocusNode();
  FocusNode nip_bps_focus = FocusNode();
  FocusNode nickname_focus = FocusNode();
  FocusNode nomor_hp_focus = FocusNode();
  FocusNode email_bps_focus = FocusNode();

  @override
  void initState() {
    super.initState();
    this.blocs = AddPegawaiBlocs();
  }

  Future<void> onClickSaveButton() async {
    try {
      if(!this.formState.currentState!.validate()){
        return;
      }
      Pegawai inputPegawai = Pegawai(
          fullname: this.fullname.text.trim(),
          fullname_with_title: this.fullname_with_title.text.trim(),
          nickname: this.nickname.text.trim(),
          nip: this.nip.text.trim(),
          old_nip: this.nip_bps.text.trim(),
          phone_number: this.nomor_hp.text.trim(),
          username: this.email_bps.text.trim(),
          status_pegawai: 0,
          jabatan: 2
      );
      await this.blocs.createPegawaiWithUserAndRole(inputPegawai);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Sukses menambahkan Pegawai",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      this.context.pop(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Gagal menambahkan Pegawai",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  @override
  Widget build(BuildContext ctx) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: Container(
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.all(Radius.circular(20.0))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Text("Tambah Pegawai Baru",style: TextStyle(fontSize: 16.0,color: Colors.white))
              ),
            )
          ]
        ),
      ),
      content: SizedBox(
          height: MediaQuery.of(this.context).size.height*0.6,
          width: MediaQuery.of(this.context).size.height*0.8,
          child: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Form(
                        key: this.formState,
                        child: Column(
                          spacing: 8.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              spacing: 8.0,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                      color: Colors.blue,
                                    ),
                                    child: RichText(
                                        text: TextSpan(
                                            text: "Nama Lengkap (Tanpa Gelar)",
                                            style: TextStyle(fontSize: 15,color: Colors.white)
                                        )
                                    )
                                ),
                                TextFormField(
                                  focusNode: this.fullname_focus,
                                  onTapOutside: (ev){
                                    this.fullname_focus.unfocus();
                                  },
                                  controller: this.fullname,
                                  validator: (input){
                                    if(input == null || input.trim().isEmpty){
                                      return "Tidak Dapat Kosong";
                                    }
                                    String cleanedInput = input!.trim();
                                    if(cleanedInput.length < 4){
                                      return "Input Terlalu Pendek";
                                    }
                                    if(cleanedInput.contains(RegExp("[0-9]"))){
                                      return "Tidak Boleh Mengandung Angka";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(15.0))
                                    ),
                                    prefixIcon: Icon(Icons.text_format)
                                  ),
                                ),
                                SizedBox(height: 8.0)
                              ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.0,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Nama Lengkap (Dengan Gelar)",
                                              style: TextStyle(fontSize: 14,color: Colors.white)
                                          )
                                      )
                                  ),
                                  TextFormField(
                                    focusNode: this.fullname_with_title_focus,
                                    onTapOutside: (ev){
                                      this.fullname_with_title_focus.unfocus();
                                    },
                                    controller: this.fullname_with_title,
                                    validator: (input){
                                      if(input == null || input.trim().isEmpty){
                                        return "Tidak Dapat Kosong";
                                      }
                                      String cleanedInput = input!.trim();
                                      if(cleanedInput.length < 4){
                                        return "Input Terlalu Pendek";
                                      }
                                      if(cleanedInput.contains(RegExp("[0-9]"))){
                                        return "Tidak Boleh Mengandung Angka";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.text_format)
                                    ),
                                    style: TextStyle(fontSize: 14.0),
                                  ),
                                  SizedBox(height: 8.0)
                                ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.0,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Nama Panggilan",
                                              style: TextStyle(fontSize: 14,color: Colors.white)
                                          )
                                      )
                                  ),
                                  TextFormField(
                                    focusNode: this.nickname_focus,
                                    onTapOutside: (ev){
                                      this.nickname_focus.unfocus();
                                    },
                                    controller: this.nickname,
                                    validator: (input){
                                      if(input == null || input.trim().isEmpty){
                                        return "Tidak Dapat Kosong";
                                      }
                                      String cleanedInput = input!.trim();
                                      if(cleanedInput.contains(RegExp("[0-9]"))){
                                        return "Tidak Boleh Mengandung Angka";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.text_format)
                                    ),
                                    style: TextStyle(fontSize: 14.0),
                                  ),
                                  SizedBox(height: 8.0)
                                ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.0,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "NIP",
                                              style: TextStyle(fontSize: 14,color: Colors.white)
                                          )
                                      )
                                  ),
                                  TextFormField(
                                    focusNode: this.nip_focus,
                                    onTapOutside: (ev){
                                      this.nip_focus.unfocus();
                                    },
                                    controller: this.nip,
                                    validator: (input){
                                      if(input == null || input.trim().isEmpty){
                                        return "Tidak Dapat Kosong";
                                      }
                                      String cleanedInput = input!.trim();
                                      RegExp regexValidator = RegExp("[0-9]{18}");
                                      if(!regexValidator.hasMatch(cleanedInput)){
                                        return "Harus 18 Digit Angka";
                                      }
                                      if(cleanedInput.length > 18){
                                        return "Harus 18 Digit Angka";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.numbers)
                                    ),
                                    style: TextStyle(fontSize: 14.0),
                                  ),
                                  SizedBox(height: 8.0)
                                ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.0,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "NIP BPS (9 Digit)",
                                              style: TextStyle(fontSize: 14,color: Colors.white)
                                          )
                                      )
                                  ),
                                  TextFormField(
                                    focusNode: this.nip_bps_focus,
                                    onTapOutside: (ev){
                                      this.nip_bps_focus.unfocus();
                                    },
                                    controller: this.nip_bps,
                                    validator: (input){
                                      if(input == null || input.trim().isEmpty){
                                        return "Tidak Dapat Kosong";
                                      }
                                      String cleanedInput = input!.trim();
                                      RegExp regexValidator = RegExp("[0-9]{9}");
                                      if(!regexValidator.hasMatch(cleanedInput)){
                                        return "Harus Terdiri dari 9 Digit Angka";
                                      }
                                      if(cleanedInput.length > 18){
                                        return "Harus Terdiri dari 9 Digit Angka";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.numbers)
                                    ),
                                    style: TextStyle(fontSize: 14.0),
                                  ),
                                  SizedBox(height: 8.0)
                                ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.0,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Nomor HP",
                                              style: TextStyle(fontSize: 14,color: Colors.white)
                                          )
                                      )
                                  ),
                                  TextFormField(
                                    focusNode: this.nomor_hp_focus,
                                    onTapOutside: (ev){
                                      this.nomor_hp_focus.unfocus();
                                    },
                                    controller: this.nomor_hp,
                                    validator: (input){
                                      if(input == null || input.trim().isEmpty){
                                        return "Tidak Dapat Kosong";
                                      }
                                      String cleanedInput = input!.trim();
                                      RegExp regexValidator = RegExp("[0-9]{10,13}");
                                      if(!regexValidator.hasMatch(cleanedInput)){
                                        return "Harus Terdiri dari 10-13 Digit Angka";
                                      }
                                      if((cleanedInput.length > 13) || (cleanedInput.length < 10)){
                                        return "Harus Terdiri dari 10-13 Digit Angka";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.numbers)
                                    ),
                                    style: TextStyle(fontSize: 14.0),
                                  ),
                                  SizedBox(height: 8.0)
                                ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.0,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Email BPS",
                                              style: TextStyle(fontSize: 14,color: Colors.white)
                                          )
                                      )
                                  ),
                                  TextFormField(
                                    focusNode: this.email_bps_focus,
                                    onTapOutside: (ev){
                                      this.email_bps_focus.unfocus();
                                    },
                                    controller: this.email_bps,
                                    validator: (input){
                                      if(input == null || input.trim().isEmpty){
                                        return "Tidak Dapat Kosong";
                                      }
                                      String cleanedInput = input!.trim();
                                      if(cleanedInput.contains(" ")){
                                        return "Tidak dapat mengandung spasi";
                                      }
                                      RegExp regexValidator = RegExp("@bps.go.id");
                                      if(!regexValidator.hasMatch(cleanedInput)){
                                        return "harus diakhiri dengan @bps.go.id";
                                      }
                                      if(cleanedInput.length < 13){
                                        return "Email Terlalu Pendek";
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(15.0))
                                        ),
                                        prefixIcon: Icon(Icons.text_format)
                                    ),
                                    style: TextStyle(fontSize: 14.0),
                                  ),
                                  SizedBox(height: 8.0)
                                ]
                            )
                          ]
                        )
                    )
                  ]
                )
            ),
          )
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
                onPressed: () async {
                  this.context.pop(false);
                },
                child: const Text("Batal",style: TextStyle(color: Colors.white)),
                style: TextButton.styleFrom(backgroundColor: Colors.black),
            ),
            SizedBox(width: 8.0),
            TextButton(
              onPressed: () async {
                await this.onClickSaveButton();
              },
              child: const Text("Simpan",style: TextStyle(color: Colors.white)),
              style: TextButton.styleFrom(backgroundColor: Colors.blue),
            )
          ]
        )
      ]
    );
  }
}