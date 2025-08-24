import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/blocs/beranda/admin/report/report_admin_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/report/report.dart';

class ReportAdminPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ReportAdminState();
  }
}

class ReportAdminState extends State<ReportAdminPage>{
  late ReportAdminBlocs blocs;
  late Future<List<Report>> allReport;
  late User authUser;
  late Pegawai pegawai;


  @override
  void initState() {
    super.initState();
    this.authUser = Provider.of<User>(this.context,listen: false);
    this.pegawai = Provider.of<Pegawai>(this.context,listen: false);
    this.blocs = ReportAdminBlocs();
    this.allReport = this.blocs.readAll();
  }

  Future<void> onClickAddReport() async {
    ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("There is no implementations",style: TextStyle(color: Colors.white)),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
  }

  Future<void> onClickReportItem(Report tim) async {
    ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("There is no implementations",style: TextStyle(color: Colors.white)),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 25.0,
                    ),
                    Padding(
                        padding: EdgeInsets.all(15.0),
                        child: FutureBuilder<List<Report>>(
                            future: this.allReport,
                            builder: (ctx,snapshot) {
                              if(snapshot.hasError || snapshot.data == null) {
                                return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                                    ]
                                );
                              }
                              if(snapshot.data!.isEmpty){
                                return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Tidak Ada Data")
                                    ]
                                );
                              }
                              return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          RichText(text: TextSpan(text: "Daftar Report",style: TextStyle(color: Colors.black87,fontSize: 18.0)))
                                        ]
                                    ),
                                    SizedBox(height: 10.0),
                                    ListView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: snapshot.data!.length,
                                        itemBuilder: (ctx2,index){
                                          var item = snapshot.data!.elementAt(index);
                                          int counter = index+1;
                                          return GestureDetector(
                                            onTap: () async {
                                              await this.onClickReportItem(item);
                                            },
                                            child: Card(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      gradient: LinearGradient(colors: [
                                                        Colors.blue[500]!,
                                                        Colors.blue[900]!
                                                      ],begin: Alignment.centerLeft,end: Alignment.centerRight),
                                                      borderRadius: BorderRadius.all(Radius.circular(5.0))
                                                  ),
                                                  child: Padding(
                                                      padding: const EdgeInsets.all(12.0),
                                                      child: Column(
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Row(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              children: [
                                                                Flexible(
                                                                    child: RichText(
                                                                        text: TextSpan(
                                                                            text: "Report by ${item.user}",
                                                                            style: TextStyle(color: Colors.white,fontSize: 17.0)
                                                                        )
                                                                    )
                                                                )
                                                              ]
                                                          ),
                                                          Row(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              children: [
                                                                Flexible(
                                                                    child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                                text: "${item.title}",
                                                                                style: TextStyle(color: Colors.white,fontSize: 17.0,fontWeight: FontWeight.bold)
                                                                            ),
                                                                            TextSpan(
                                                                                text: "\n"
                                                                            ),
                                                                            TextSpan(
                                                                                text: "${item.desc}",
                                                                                style: TextStyle(color: Colors.white,fontSize: 16.0)
                                                                            )
                                                                          ]
                                                                        )
                                                                    )
                                                                )
                                                              ]
                                                          )
                                                        ],
                                                      )
                                                  ),
                                                )
                                            ),
                                          );
                                        }
                                    )
                                  ]
                              );
                            }
                        )
                    ),
                  ]
              )
          )
      )
    );
  }
}