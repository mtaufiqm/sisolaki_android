
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/blocs/beranda/admin/tim/tim_admin_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';

class TimAdminPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return TimAdminState();
  }
}

class TimAdminState extends State<TimAdminPage>{
  late TimAdminBlocs blocs;
  late Future<List<Tim>> allTim;
  late User authUser;
  late Pegawai pegawai;


  @override
  void initState() {
    super.initState();
    this.authUser = Provider.of<User>(this.context,listen: false);
    this.pegawai = Provider.of<Pegawai>(this.context,listen: false);
    this.blocs = TimAdminBlocs();
    this.allTim = this.blocs.readAll();
  }

  Future<void> onClickAddTim() async {
    var result = await this.context.push<bool>(
      "/admin_page/add_tim",
      extra: {
        "user":this.authUser,
        "pegawai":this.pegawai
      }
    );
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.allTim = this.blocs.readAll();
    });
  }

  Future<void> onClickTimItem(Tim tim) async {
    try {
      var result = await this.context.push<bool>(
        "/admin_page/tim_detail",
        extra: {
          "user":this.authUser,
          "pegawai":this.pegawai,
          "tim":tim
        }
      );
      if(result == null || result == false){
        return;
      }
      this.setState(() {
        this.allTim = this.blocs.readAll();
      });
    } catch(err){

    }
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
                      height: 15.0,
                    ),
                    Padding(
                        padding: EdgeInsets.all(15.0),
                        child: FutureBuilder<List<Tim>>(
                            future: this.allTim,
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
                                          RichText(text: TextSpan(text: "Daftar Tim",style: TextStyle(color: Colors.black87,fontSize: 18.0)))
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
                                              await this.onClickTimItem(item);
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
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Flexible(
                                                            child: RichText(
                                                              text: TextSpan(
                                                                text: "Tim ${item.title}",
                                                                style: TextStyle(color: Colors.white,fontSize: 17.0)
                                                              )
                                                            )
                                                        ),
                                                      ]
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
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "add_tim",
        onPressed: () async {
          await this.onClickAddTim();
        },
        child: Icon(Icons.add,color: Colors.white),
        backgroundColor: Colors.blue,
      ),
    );
  }
}