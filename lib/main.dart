import 'package:flutter/material.dart';
import 'package:my_app/pages/createAccountPage.dart';
import 'package:my_app/pages/homepage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: Colors.redAccent,
          secondary: Colors.blueAccent
        )
      ),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: Createaccountpage(),
    );
  }
}