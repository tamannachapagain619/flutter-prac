import 'package:flutter/material.dart';
import 'package:my_app/pages/cartPage.dart';
import 'package:my_app/pages/homepage.dart';
import 'package:my_app/pages/profilePage.dart';
import 'package:my_app/pages/wishlistPage.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

int currentIndex = 0;
class _BottomnavbarState extends State<Bottomnavbar> {
  @override
  Widget build(BuildContext context) {

    List<Widget> pages =[
     Homepage(),
     Cartpage(),
     Wishlistpage(),
     Profilepage()
    ];
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
          onTap: (value){
          setState(() {
            currentIndex=value;
          });
          },
          selectedItemColor: Colors.redAccent,
          unselectedItemColor: Colors.grey,

          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined, size: 20,), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined, size: 20,), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border, size: 20,), label: 'Wishlist'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline, size: 20,), label: 'Profile'),
      ]),

      body:pages[currentIndex] ,
    );
  }
}
