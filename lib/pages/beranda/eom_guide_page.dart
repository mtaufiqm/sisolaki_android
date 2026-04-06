import 'package:flutter/material.dart';

class EomGuidePage extends StatelessWidget {
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return SimpleDialog(
      children: [
        Container(
            margin: EdgeInsets.all(0.0),
            padding: EdgeInsets.all(15.0),
            height: MediaQuery.of(context).size.height*0.7,
            width: MediaQuery.of(context).size.width*0.7,
            child: SingleChildScrollView(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                            child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                    text: "Panduan Pengisian",
                                    style: TextStyle(
                                        fontFamily: "Avocado",
                                        fontSize: 16.0,
                                        color: Colors.blue
                                    )
                                )
                            )
                        )
                      ]
                    ),
                    SizedBox(height: 10.0),
                    Flexible(
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              RichText(
                                  textAlign: TextAlign.start,
                                  text: TextSpan(
                                      style: TextStyle(),
                                      children: [
                                        TextSpan(
                                            text: "Penilaian Employee of The Month dilakukan dengan 2 penilaian",
                                            style: TextStyle(
                                                fontFamily: "Avocado",
                                                fontSize: 14.0,
                                                color: Colors.black54
                                            )
                                        )
                                      ]
                                  )
                              )
                            ]
                        )
                    ),
                    SizedBox(height: 10.0),
                    Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            RichText(
                                textAlign: TextAlign.start,
                                text: TextSpan(
                                  children: [
                                    WidgetSpan(child: Icon(Icons.circle,color: Colors.blue,size: 17.0),alignment:PlaceholderAlignment.middle),
                                    TextSpan(
                                        text: " Voting Pegawai",
                                        style: TextStyle(
                                            fontFamily: "Avocado",
                                            fontSize: 14.0,
                                            color: Colors.black87
                                        )
                                    ),
                                    TextSpan(
                                        text: "\nPegawai memilih 2 Pegawai dari Daftar Kandidat yang dirasa cocok menjadi Employee Of the Month bulan ini.",
                                        style: TextStyle(
                                            fontFamily: "Avocado",
                                            fontSize: 14.0,
                                            color: Colors.black54
                                        )
                                    )
                                  ]
                                )
                            )
                          ]
                        )
                    ),
                    SizedBox(height: 8.0),
                    Flexible(
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              RichText(
                                  textAlign: TextAlign.start,
                                  text: TextSpan(
                                      style: TextStyle(),
                                      children: [
                                        WidgetSpan(child: Icon(Icons.circle,color: Colors.blue,size: 17.0),alignment:PlaceholderAlignment.middle),
                                        TextSpan(
                                            text: " Penilaian 360",
                                            style: TextStyle(
                                                fontFamily: "Avocado",
                                                fontSize: 14.0,
                                                color: Colors.black87
                                            )
                                        ),
                                        TextSpan(
                                          text: "\nPegawai memberikan Penilaian 360 untuk masing-masing Kandidat. Penilaian berdasarkan implementasi nilai-nilai BerAKHLAK dan Budaya Organisasi BPS.",
                                          style: TextStyle(
                                              fontFamily: "Avocado",
                                              fontSize: 14.0,
                                              color: Colors.black54
                                          )
                                        )
                                      ]
                                  )
                              )
                            ]
                        )
                    )
                  ]
              ),
            )
        )
      ]
    );
  }
}