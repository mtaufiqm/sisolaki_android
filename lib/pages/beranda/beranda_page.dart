import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/blocs/beranda/beranda_blocs.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:intl/intl.dart';

class BerandaPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return BerandaState();
  }
}


class BerandaState extends State<BerandaPage> {
  late BerandaBlocs berandaBlocs;
  late User authUser;
  late Pegawai pegawai;
  late Future<List<EomPenilaian>> listPenilaian;
  
  @override
  void initState() {
    super.initState();
    this.berandaBlocs = BerandaBlocs();
    this.authUser = Provider.of<User>(this.context,listen: false);
    this.pegawai = Provider.of<Pegawai>(this.context,listen: false);
    this.listPenilaian = this.berandaBlocs.loadAll();
  }
  
  
  bool isAdmin() {
    if(this.authUser.isContainsOne(["SUPERADMIN","ADMIN","KEPALA","KASUBBAG"])){
      return true;
    }
    return false;
  }

  Widget? isShowAdminButton() {
    if(!this.isAdmin()){
      return null;
    }
    return FloatingActionButton(
        onPressed: () async {
          this.context.push("/admin_page",extra: {
            "user":this.authUser,
            "pegawai":this.pegawai
          });
        },
        child: Icon(Icons.admin_panel_settings,color: Colors.white),
        backgroundColor: Colors.blue,
    );

  }

  Future<void> onClickItem(EomPenilaian item) async {
    await this.context.push("/eom_penilaian/",extra: {
      "user":this.authUser,
      "pegawai":this.pegawai,
      "penilaian":item
    });
  }
  

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20.0),
                Card(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Colors.blue,
                            Colors.green,
                            Colors.orange
                          ]
                      )
                    ),
                    child: SizedBox(
                        height: 150.0,
                        width: double.maxFinite,
                        child: Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Center(
                              child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    RichText(
                                        text: TextSpan(
                                            text: "Halo, ${this.pegawai.fullname}!",
                                            style: TextStyle(color: Colors.white,fontSize: 16.0)
                                        )
                                    ),
                                    SizedBox(height: 15.0),
                                    RichText(
                                        text: TextSpan(
                                            text: "Selamat Datang di \"SISOLA KI\"",
                                            style: TextStyle(color: Colors.white,fontSize: 18.0)
                                        )
                                    ),
                                    RichText(
                                        text: TextSpan(
                                            text: "(Sistem Informasi Online Laporan Kinerja Pegawai)",
                                            style: TextStyle(color: Colors.white,fontSize: 13.0)
                                        )
                                    )
                                  ]
                              ),
                            )
                        )
                    )
                  )
                ),
                Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10.0,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RichText(
                                text: TextSpan(
                                    text: "Employee Of The Month",
                                    style: TextStyle(color: Colors.black87,fontSize: 17.0,fontWeight: FontWeight.bold)
                                )
                            )
                          ],
                        ),
                        FutureBuilder(
                            future: this.listPenilaian,
                            builder: (ctx2,snapshot) {
                              if(snapshot.hasError || snapshot.data == null){
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                                  ],
                                );
                              }
                              if(snapshot.data!.length == 0){
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    RichText(
                                        text: TextSpan(
                                            text: "Tidak Ada Data",
                                            style: TextStyle(color: Colors.black87,fontSize: 14.0)
                                        )
                                    )
                                  ],
                                );
                              }

                              return ListView.builder(
                                  controller: this.berandaBlocs.scrollController,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: snapshot.data!.length,
                                  itemBuilder: (ctx3,index){
                                    EomPenilaian item = snapshot.data!.elementAt(index);


                                    String date = item.periode+"-01";
                                    DateTime dateObject = DateTime.parse(date);
                                    String month = DateFormat("MM").format(dateObject);
                                    String monthName = monthNameMap[month]??"NULL";
                                    String year = DateFormat("yyyy").format(dateObject);
                                    DateTime startDateObject = DateTime.parse(item.start_date);
                                    DateTime endDateObject = DateTime.parse(item.end_date);
                                    String dayOfMonthStart = DateFormat("dd").format(startDateObject);
                                    String monthStart = monthNameMap[DateFormat("MM").format(startDateObject)]??"?";
                                    String dayOfMonthEnd = DateFormat("dd").format(endDateObject);
                                    String monthEnd = monthNameMap[DateFormat("MM").format(endDateObject)]??"?";
                                    return GestureDetector(
                                      onTap: () async {
                                        await this.onClickItem(item);
                                      },
                                      child: Card(
                                        margin: const EdgeInsets.symmetric(vertical: 10),
                                        elevation: 6,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        shadowColor: Colors.blue,
                                        clipBehavior: Clip.antiAlias,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // Title + Subtitle
                                            Padding(
                                              padding: const EdgeInsets.all(16.0),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Employee of The Month - ${monthName} ${year}",
                                                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    "Periode $dayOfMonthStart $monthStart - $dayOfMonthEnd $monthEnd",
                                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                      color: Colors.grey[700],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Actions
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                TextButton(
                                                  onPressed: () async {
                                                    await this.onClickItem(item);
                                                  },
                                                  child: const Text('BUKA',style: TextStyle(color: Colors.black87),),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    );
                                  }
                              );
                            }
                        )
                      ]
                    )
                )
              ]
            )
          )
      ),
      floatingActionButton: this.isShowAdminButton(),
    );
  }
}