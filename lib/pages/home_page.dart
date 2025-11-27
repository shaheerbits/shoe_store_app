import 'package:custom_01/pages/cart_page.dart';
import 'package:custom_01/pages/explore_shoes_page.dart';
import 'package:flutter/material.dart';

class ShoeStoreAppHomePage extends StatefulWidget {
  const ShoeStoreAppHomePage({super.key});

  @override
  State<ShoeStoreAppHomePage> createState() => _ShoeStoreAppHomePageState();
}

class _ShoeStoreAppHomePageState extends State<ShoeStoreAppHomePage> {
  int selectedPage = 0;

  final pages = const [ExploreShoesPage(), CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedPage],
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 0,
        unselectedFontSize: 0,
        selectedItemColor: Theme.of(context).colorScheme.tertiary,
        iconSize: 35,
        onTap: (value) => setState(() {
          selectedPage = value;
        }),
        currentIndex: selectedPage,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ''),
        ],
      ),
    );
  }
}
