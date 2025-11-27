import 'package:custom_01/cart_provider.dart';
import 'package:custom_01/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        title: 'Saphire - Shoes and Nike',

        theme: ThemeData(
          colorScheme: ColorScheme.dark().copyWith(
            tertiary: Color.fromRGBO(141, 224, 89, 0.4),
          ),
          fontFamily: 'Noto Sans',
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.transparent,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontSize: 20,
              color: Color.fromRGBO(200, 200, 200, 1),
            ),
          ),
        ),

        debugShowCheckedModeBanner: false,
        home: ShoeStoreAppHomePage(),
      ),
    );
  }
}
