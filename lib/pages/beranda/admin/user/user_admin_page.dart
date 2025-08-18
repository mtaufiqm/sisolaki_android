import 'package:flutter/material.dart';
import 'package:sisolaki/blocs/beranda/admin/user/user_admin_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';

class UserAdminPage extends StatefulWidget {
  @override
  State<UserAdminPage> createState() => UserAdminPageState();
}

class UserAdminPageState extends State<UserAdminPage> {
  late UserAdminBlocs blocs;
  late Future<List<UserDetails>> allUser;

  @override
  void initState() {
    super.initState();
    this.blocs = UserAdminBlocs();
    this.allUser = this.blocs.getAllUser();
  }

  Future<void> onClickAddUser() async {

  }

  @override
  Widget build(BuildContext context) {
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
                    child: FutureBuilder<List<UserDetails>>(
                        future: this.allUser,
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
                                    RichText(text: TextSpan(text: "Daftar Akun",style: TextStyle(color: Colors.black87,fontSize: 19.0)))
                                  ]
                              ),
                              SizedBox(height: 10.0),
                              TextField(
                                controller: this.blocs.searchController,
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
                                    prefixIcon: Icon(Icons.search,color: Colors.blue)
                                ),
                                onChanged: (val) {
                                  var result = this.blocs.filterUser(snapshot.data!);
                                  this.setState(() {
                                    this.blocs.allUser = result;
                                  });
                                },
                              ),
                              SizedBox(height: 10.0),
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: this.blocs.allUser.length,
                                  itemBuilder: (ctx2,index){
                                    var item = this.blocs.allUser.elementAt(index);
                                    return ListTile(
                                      title: Text("${item.username}"),
                                      subtitle: Text("Status : ${item.is_active?'AKTIF':'TIDAK AKTIF'}"),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          IconButton(
                                            constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                            onPressed: () async {

                                            },
                                            padding: EdgeInsets.all(5),
                                            icon: Icon(Icons.edit,color: Colors.white),
                                            iconSize: 20.0,
                                            style: IconButton.styleFrom(backgroundColor: Colors.blue),
                                          ),
                                          IconButton(
                                            constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                            onPressed: () async {

                                            },
                                            padding: EdgeInsets.all(5),
                                            icon: Icon(Icons.delete,color: Colors.white),
                                            iconSize: 20.0,
                                            style: IconButton.styleFrom(backgroundColor: Colors.red),
                                          ),
                                        ]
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
          heroTag: "add_user",
          onPressed: () async {
            await this.onClickAddUser();
          },
          child: Icon(Icons.add,color: Colors.white),
          backgroundColor: Colors.blue,
      ),
    );
  }
}