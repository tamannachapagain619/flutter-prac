import 'package:flutter/material.dart';
import 'package:my_app/pages/cartPage.dart';
import 'package:my_app/pages/homepage.dart';
import 'package:my_app/pages/profilePage.dart';
import 'package:my_app/pages/wishlistPage.dart';
import 'package:my_app/provider/cartProvider.dart';
import 'package:provider/provider.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    List<Widget> pages = [
      Homepage(),
      Cartpage(),
      Wishlistpage(),
      Profilepage()
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,

        items: [

          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 20),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Consumer<Cartprovider>(
              builder: (context, cart, child) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(Icons.shopping_cart_outlined, size: 20),

                    if (cart.cartItems.isNotEmpty)
                      Positioned(
                        right: -6,
                        top: -6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            cart.cartItems.length.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            label: 'Cart',
          ),

          const BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border, size: 20),
            label: 'Wishlist',
          ),

          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 20),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}