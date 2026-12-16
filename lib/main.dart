import 'package:flutter/material.dart';
import 'package:flutter_shop/pages/bottomnav.dart';
import 'package:flutter_shop/pages/home.dart';
import 'package:flutter_shop/pages/login.dart';
import 'package:flutter_shop/pages/onboarding.dart';
import 'package:flutter_shop/pages/productDetails.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shop',
      home: Bottomnav(),
    );
  }
}
