import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class EomPenilaian360Page extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;
  List<EomPenilaian360Details> penilaian360;

  EomPenilaian360Page(this.authUser,this.pegawai,this.penilaian,this.penilaian360);

  @override
  State<StatefulWidget> createState() {
    return EomPenilaian360State();
  }
}


class EomPenilaian360State extends State<EomPenilaian360Page> {
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  Future<void> onClickItemCard(EomPenilaian360Details object) async {
    var result = await this.context.push<bool>("/eom_penilaian360/item",extra: {
      "user":this.widget.authUser,
      "pegawai":this.widget.pegawai,
      "penilaian":this.widget.penilaian,
      "penilaian360":object
    });
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      object.is_complete = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () async {
              this.context.pop<bool>(true);
            },
            icon: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white)
        ),
        title: RichText(
            text: TextSpan(
              text: "Penilaian 360 Kandidat EoM",
              style: TextStyle(color: Colors.white,fontSize: 18.0)
            )
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                    Colors.blue,Colors.green,Colors.orange
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight
              )
          ),
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 30.0),
                    ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        controller: this.scrollController,
                        itemCount: this.widget.penilaian360.length,
                        itemBuilder: (ctx,index) {
                          var item = this.widget.penilaian360.elementAt(index);
                          return GestureDetector(
                              onTap: () async {
                                await this.onClickItemCard(item);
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
                                              "${item.candidate?.pegawai?.p_fullname_with_title}",
                                              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            "Tim ${item.candidate?.tim?.tim_title}",
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                  padding: EdgeInsets.all(5.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                    color: item.is_complete?Colors.green:Colors.orange,
                                                  ),
                                                  child: RichText(
                                                      text: TextSpan(
                                                          text: "Status ${item.is_complete?'Selesai Dinilai':'Belum Dinilai'}",
                                                          style: TextStyle(fontSize: 12,color: Colors.white)
                                                      )
                                                  )
                                              ),
                                              Container(
                                                  padding: EdgeInsets.all(5.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                    color: item.is_complete?Colors.green:Colors.orange,
                                                  ),
                                                  child: RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          WidgetSpan(
                                                              child: Icon(
                                                                  Icons.star,
                                                                  color: Colors.white,
                                                                  size: 15.0,
                                                              )
                                                          ),
                                                          TextSpan(
                                                              text: "Nilai ${item.value.round()}",
                                                              style: TextStyle(fontSize: 15.0,color: Colors.white)
                                                          )
                                                        ]
                                                      )
                                                  )
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              )
                          );
                        }
                    )
                  ]
                )
            )
          )
      ),
    );
  }
}