import 'package:flutter/material.dart';
import 'package:flutter_application_6/home/main_Food_page.dart';
import 'package:flutter_application_6/models/cart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final CartModel cart = CartModel();

  @override
  Widget build(BuildContext context) {
    final Color seed = const Color(0xFFF7CDE1); // pastel pink seed
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Donuts Yumi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F7FB),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(0, 231, 176, 176),
          foregroundColor:  Color.fromARGB(255, 253, 172, 218),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: MainFoodPage(cart: cart, onCartChanged: () => setState(() {})),
    );
  }
}
