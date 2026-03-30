import 'package:flutter/material.dart';

import 'package:flutter_application_1/pages/splash_page.dart';
import 'package:flutter_application_1/pages/sign_in_page.dart';
import 'package:flutter_application_1/pages/sign_up_page.dart';
import 'package:flutter_application_1/pages/home_screen.dart';
import 'package:flutter_application_1/pages/info_page.dart';
import 'package:flutter_application_1/pages/cart_page.dart';
import 'package:flutter_application_1/pages/tab_bar.dart';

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

      initialRoute: '/', 
      routes: {
        '/': (context) => const SplashPage(),
        '/login': (context) => const SignInPage(),
        '/signup': (context) => const SignUpPage(),
        '/home': (context) => const CustomBottomNavigationBar(),
        '/info': (context) => const DonutInfo(),
        '/cart': (context) => const CartPage(),
      },
    );
  }
}