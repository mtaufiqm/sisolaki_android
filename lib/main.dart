import 'package:flutter/material.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/helper/local_storage.dart';
import 'package:sisolaki/router/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.initLocalStorage();
  await DateTimeHelper.initInstance();
  runApp(
    MaterialApp.router(
      routerConfig: appRoute,
    )
  );
}