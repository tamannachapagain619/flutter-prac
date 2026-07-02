import 'package:flutter/material.dart';

class Wishlistpage extends StatefulWidget {
  const Wishlistpage({super.key});

  @override
  State<Wishlistpage> createState() => _WishlistpageState();
}

class _WishlistpageState extends State<Wishlistpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Wishlist", style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),),
      ),

      body: SafeArea(child: Center(
        child: Text("This is wishlist Page", style: TextStyle(
          fontSize: 16
        ),),
      )),
    );
  }
}