import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shop/pages/bottomnav.dart';
import 'package:flutter_shop/pages/home.dart';
import 'package:flutter_shop/pages/login.dart';
import 'package:flutter_shop/pages/onboarding.dart';
import 'package:flutter_shop/pages/productDetails.dart';
import 'package:flutter_shop/pages/signup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
      home: Signup(),
    );
  }
}
