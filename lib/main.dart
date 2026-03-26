import 'package:flutter/material.dart';

import 'package:flutter_application_1/pages/cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Glazed App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      // home: const SplashPage(), 
      // home: const SignInPage(),
      // home: const SignUpPage(),
      // home: const HomeScreenDonuts(),
      // home: const DonutInfo(),
      home: const CartPage(),
    );
  }
}