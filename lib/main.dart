import 'package:easylearn_contact_app/screens/auth/register.dart';
import 'package:easylearn_contact_app/screens/auth/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( debugShowCheckedModeBanner: false,
      title:"The Easy Learn Contact App" ,
      theme: ThemeData(),
      home: SplashScreen(),
    );
  }
}
