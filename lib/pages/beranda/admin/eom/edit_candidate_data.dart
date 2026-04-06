import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/editcandidatedata_blocs.dart';
import 'package:sisolaki/models/eom/eom_data.dart';

class EditCandidateData extends StatelessWidget {
  EomData data;

  EditCandidateDataBlocs blocs = EditCandidateDataBlocs();
  TextEditingController ckpController = TextEditingController();
  TextEditingController kjkController = TextEditingController();

  EditCandidateData(this.data) {
    this.ckpController.text = this.data.ckp.toString();
    this.kjkController.text = this.data.kjk.toString();
  }

  GlobalKey<FormState> formState = GlobalKey<FormState>();

  Future<void> onClickSaveButton(BuildContext context) async {
    try {
      if(!this.formState.currentState!.validate()){
        return;
      }
      var newKjkValue = double.tryParse(this.kjkController.text.trim())??0.0;
      var newCkpValue = double.tryParse(this.ckpController.text.trim())??0.0;
      EomData newData = this.data.copyWith(
        kjk: newKjkValue,
        ckp: newCkpValue
      );
      await this.blocs.editData(this.data.candidate,newData);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sukses Edit Data",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      context.pop<bool>(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gagal Edit Data ${err}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.all(7.0),
            padding: EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              gradient: LinearGradient(colors: [
                Colors.blue[600]??Colors.blue,
                Colors.blue[800]??Colors.blue
              ]),
            ),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(child: RichText(text: TextSpan(text: "Edit Data",style: TextStyle(color: Colors.white,fontSize: 16.0))))
                ]
            ),
          )
        ]
      ),
      content: Container(
       width: MediaQuery.of(context).size.width*0.8,
       padding: EdgeInsets.all(10.0),
       child: Form(
         key: this.formState,
         child: Column(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             mainAxisSize: MainAxisSize.min,
             children: [
               Row(
                 mainAxisSize: MainAxisSize.min,
                 children: [
                   Container(
                       padding: const EdgeInsets.all(8.0),
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.all(Radius.circular(5.0)),
                         color: Colors.blue,
                       ),
                       child: RichText(
                           text: const TextSpan(
                               text: "Nilai KJK",
                               style: TextStyle(fontSize: 15,color: Colors.white)
                           )
                       )
                   ),
                 ],
               ),
               SizedBox(height: 7.0),
               TextFormField(
                 validator: (value) {
                   if(value == null){
                     return "Tidak boleh kosong";
                   }
                   var cleanedVal = value!.trim();
                   var convertedVal = double.tryParse(cleanedVal);
                   if(convertedVal == null){
                     return "Pastikan isian numeric";
                   }
                   if(convertedVal < 0.0 || convertedVal > 210.0){
                     return "Isian diluar range";
                   }
                   return null;
                 },
                 controller: this.kjkController,
                 decoration: InputDecoration(
                     hintText: "Kekurangan Jam Kerja",
                     border: OutlineInputBorder(
                         borderRadius: BorderRadius.all(Radius.circular(5.0))
                     ),
                     prefixIcon: Icon(Icons.numbers)
                 ),
                 style: TextStyle(fontSize: 15.0,color: Colors.black87),
               ),
               SizedBox(
                 height: 10.0,
               ),
               Row(
                 mainAxisSize: MainAxisSize.min,
                 children: [
                   Container(
                       padding: const EdgeInsets.all(8.0),
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.all(Radius.circular(5.0)),
                         color: Colors.blue,
                       ),
                       child: RichText(
                           text: const TextSpan(
                               text: "Nilai CKP",
                               style: TextStyle(fontSize: 15,color: Colors.white)
                           )
                       )
                   ),
                 ],
               ),
               SizedBox(height: 7.0),
               TextFormField(
                 validator: (value) {
                   if(value == null){
                     return "Tidak boleh kosong";
                   }
                   var cleanedVal = value!.trim();
                   var convertedVal = double.tryParse(cleanedVal);
                   if(convertedVal == null){
                     return "Pastikan isian numeric";
                   }
                   if(convertedVal < 0.0 || convertedVal > 100.0){
                     return "Isian diluar range";
                   }
                   return null;
                 },
                 controller: this.ckpController,
                 decoration: InputDecoration(
                     hintText: "Capaian Kinerja Pegawai",
                     border: OutlineInputBorder(
                         borderRadius: BorderRadius.all(Radius.circular(5.0))
                     ),
                     prefixIcon: Icon(Icons.numbers)
                 ),
                 style: TextStyle(fontSize: 15.0,color: Colors.black87),
               ),
             ]
         ),
       ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(7.0),
          child: Row(
            spacing: 10.0,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () async {
                  context.pop<bool>(false);
                },
                child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      boxShadow: [BoxShadow(blurRadius: 2.0,color: Colors.black)],
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                          colors: [
                            Colors.black87,
                            Colors.black54
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight
                      )
                    ),
                    child: RichText(
                        text: const TextSpan(
                            text: "Batal",
                            style: TextStyle(fontSize: 15,color: Colors.white)
                        )
                    )
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await this.onClickSaveButton(context);
                },
                child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      boxShadow: [BoxShadow(blurRadius: 2.0,color: Colors.green)],
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                          colors: [
                            Colors.green[700]??Colors.green,
                            Colors.green[500]??Colors.green
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight
                      )
                    ),
                    child: RichText(
                        text: const TextSpan(
                            text: "Simpan",
                            style: TextStyle(fontSize: 15,color: Colors.white)
                        )
                    )
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
