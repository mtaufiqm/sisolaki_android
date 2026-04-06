import 'package:flutter/material.dart';

class SnackbarHelper {
  static void showSuccess(BuildContext ctx, String? message) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: RichText(text: TextSpan(text: message??'SUCCESS',style: TextStyle(color: Colors.white,fontSize: 13.0)),textAlign: TextAlign.start),backgroundColor: Colors.green,duration: Duration(seconds: 2)));
  }

  static void showError(BuildContext ctx, String? message) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: RichText(text: TextSpan(text: message??'ERROR OCCURRED',style: TextStyle(color: Colors.white,fontSize: 13.0)),textAlign: TextAlign.start),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
  }

  static void showInfo(BuildContext ctx, String? message) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: RichText(text: TextSpan(text: message??'INFO',style: TextStyle(color: Colors.white,fontSize: 13.0)),textAlign: TextAlign.start),backgroundColor: Colors.blue,duration: Duration(seconds: 2)));
  }

}