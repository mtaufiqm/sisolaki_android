import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/user/user_detail_blocs.dart';
import 'package:sisolaki/models/auth/role.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/user/add_role.dart';

class UserDetailPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  UserDetails selectedUser;

  UserDetailPage(this.authUser,this.pegawai,this.selectedUser);

  @override
  State<UserDetailPage> createState() => UserDetailState();
}

class UserDetailState extends State<UserDetailPage> {
  late UserDetailBlocs blocs;
  late Future<List<Role>> listRole;

  @override
  void initState() {
    super.initState();
    this.blocs = UserDetailBlocs();
    this.listRole = this.blocs.readRolesByUsername(this.widget.selectedUser.username);
  }

  Future<void> onClickAddRole(UserDetails selectedUser) async {
    var result = await showModalBottomSheet<bool>(
        context: this.context,
        builder: (ctx) {
          return AddRole(this.widget.authUser, this.widget.pegawai, selectedUser);
        }
    );
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.listRole = this.blocs.readRolesByUsername(this.widget.selectedUser.username);
    });
  }

  Future<void> onClickResetPassword() async {
    try {
      var result = await showDialog<bool>(
          context: this.context,
          builder: (ctx) {
            return AlertDialog(
                title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Konfirmasi",
                        style: TextStyle(color: Colors.black87,fontSize: 15.0,fontWeight: FontWeight.bold),
                      )
                  ),
                ),
                titlePadding: EdgeInsets.all(7.0),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                        padding: EdgeInsets.all(15.0),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                  child: RichText(
                                      text: TextSpan(
                                        text: "Yakin ingin me-reset password Akun ${this.widget.selectedUser.username}? \n\nPassword akan Di-Reset menjadi : \n\nbpssulsel_7300",
                                        style: TextStyle(color: Colors.black87,fontSize: 15.0),
                                      )
                                  )
                              )
                            ]
                        )
                    )
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () async {
                      this.context.pop(false);
                    },
                    child: Text("Batalkan",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.black87),
                  ),
                  SizedBox(width: 5.0),
                  TextButton(
                    onPressed: () async {
                      this.context.pop(true);
                    },
                    child: Text("Yakin",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.green),
                  )
                ]
            );
          }
      );
      if(result == null || result == false){
        return;
      }
      await this.blocs.resetPasswordByUsername(this.widget.selectedUser.username);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses Melakukan Reset Password",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal melakukan reset password ${err}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Future<void> onClickDeleteRoles() async {
    try {
      await this.blocs.clearRolesByUsername(this.widget.selectedUser.username);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses Menghapus Role untuk ${this.widget.selectedUser.username}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      this.setState(() {
        this.listRole = this.blocs.readRolesByUsername(this.widget.selectedUser.username);
      });
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Gagal menghapus role",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext ctx){
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              this.context.pop<bool>(false);
            },
            icon: Icon(Icons.arrow_back_ios_new_sharp,color: Colors.black87),
            color: Colors.transparent,
          ),
          title: RichText(
              softWrap: true,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                  text: "User Details",
                  style: TextStyle(
                      color: Colors.black87,
                      fontSize: 20.0
                  )
              )
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min ,
                children: [
                  SizedBox(height: 15.0),
                  Card(
                    elevation: 10.0,
                    shadowColor: Colors.black54,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                          spacing: 8.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 5.0),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.person,color: Colors.black,size: 50.0),
                                Flexible(
                                  child: RichText(
                                      text: TextSpan(
                                          text: "Informasi User",
                                          style: TextStyle(color: Colors.black,fontSize: 18.0)
                                      )
                                  ),
                                )

                              ],
                            ),
                            SizedBox(height: 10.0),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Username",
                                              style: TextStyle(fontSize: 15,color: Colors.white)
                                          )
                                      )
                                  ),
                                  const SizedBox(height: 8.0),
                                  Row(
                                      children: [
                                        Flexible(
                                            child: RichText(
                                                text: TextSpan(
                                                    text: "${this.widget.selectedUser.username}",
                                                    style: TextStyle(color: Colors.black54,fontSize: 15.0)
                                                )
                                            )
                                        )
                                      ]
                                  )
                                ]
                            ),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                        color: Colors.blue,
                                      ),
                                      child: RichText(
                                          text: TextSpan(
                                              text: "Status Akun",
                                              style: TextStyle(fontSize: 15,color: Colors.white)
                                          )
                                      )
                                  ),
                                  const SizedBox(height: 8.0),
                                  Row(
                                      children: [
                                        Flexible(
                                            child: RichText(
                                                text: TextSpan(
                                                    text: "${this.widget.selectedUser.is_active?'AKTIF':'TIDAK AKTIF'}",
                                                    style: TextStyle(color: Colors.black54,fontSize: 15.0)
                                                )
                                            )
                                        )
                                      ]
                                  )
                                ]
                            )
                          ]
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Card(
                    child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: 15.0),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.people_outline,color: Colors.black,size: 50.0),
                                  Flexible(
                                    child: RichText(
                                        text: TextSpan(
                                            text: "Daftar Role",
                                            style: TextStyle(color: Colors.black,fontSize: 18.0)
                                        )
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: 10.0),
                              FutureBuilder<List<Role>>(
                                  future: this.listRole,
                                  builder: (ctx,snapshot) {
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
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: snapshot.data!.length,
                                        itemBuilder: (ctx3,index){
                                          Role item = snapshot.data!.elementAt(index);
                                          return Card(
                                            margin: const EdgeInsets.symmetric(vertical: 3),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            color: Colors.white,
                                            clipBehavior: Clip.antiAlias,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  // Title + Subtitle
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Flexible(child: Text(
                                                          " ${item.desc}",
                                                          style: TextStyle(fontSize: 14.0,color: Colors.black87)
                                                      ))
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        });
                                  }
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                      onPressed: () async {
                                        await this.onClickAddRole(this.widget.selectedUser);
                                      },
                                      padding: EdgeInsets.all(5),
                                      icon: Icon(Icons.add,color: Colors.white),
                                      iconSize: 20.0,
                                      style: IconButton.styleFrom(backgroundColor: Colors.blue),
                                    ),
                                    IconButton(
                                      constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                      onPressed: () async {
                                        await this.onClickDeleteRoles();
                                      },
                                      padding: EdgeInsets.all(5),
                                      icon: Icon(Icons.delete,color: Colors.white),
                                      iconSize: 20.0,
                                      style: IconButton.styleFrom(backgroundColor: Colors.red),
                                    )
                                  ]
                              )
                            ]
                        )
                    ),
                  ),
                  SizedBox(height: 30.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await this.onClickResetPassword();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                                colors: [
                                  Colors.red[500]??Colors.red,
                                  Colors.red[900]??Colors.red
                                ]
                            ),
                            borderRadius: BorderRadius.circular(10.0)
                          ),
                          child: Row(
                            spacing: 7.0,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.lock_reset,color: Colors.white),
                              RichText(text: TextSpan(text: "Reset Password",style: TextStyle(fontSize: 15.0,color: Colors.white)))
                            ]
                          )
                        ),
                      )
                    ]
                  )
                ],
              ),
            ),
          ),
        )
    );
  }
}