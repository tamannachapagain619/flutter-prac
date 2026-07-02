import 'package:flutter/material.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Profile", style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),),
      ),

      body: SafeArea(child: Center(
        child: Text("This is Profile Page", style: TextStyle(
          fontSize: 16
        ),),
      )),
    );
  }
}