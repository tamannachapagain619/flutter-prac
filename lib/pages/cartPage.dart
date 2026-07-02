import 'package:flutter/material.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Cart", style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),),
      ),

      body: SafeArea(child: Center(
        child: Text("This is Cart Page", style: TextStyle(
          fontSize: 16
        ),),
      )),
    );
  }
}