import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/address/index.dart';
import 'package:sell/constant.dart';
import 'package:sell/info/index.dart';
import 'package:sell/landing.dart';
import 'package:sell/layout.dart';
import 'package:sell/order/index.dart';
import 'package:sell/order/payment.dart';
import 'package:sell/product/list.dart';

import 'auth/signin.dart';
import 'auth/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sell',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: appPrimaryColor),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case "/":
            return CupertinoPageRoute(builder: (_) => LandingView());
          case "/signin":
            return CupertinoPageRoute(builder: (_) => const SigninView());
          case "/signup":
            return CupertinoPageRoute(builder: (_) => const SignupView());
          case "/order":
            return CupertinoPageRoute(builder: (_) => const OrderListView());
          case "/info":
            return CupertinoPageRoute(builder: (_) => const InfoView());
          case "/address":
            return CupertinoPageRoute(builder: (_) => const AddressListView());
          case "/payment":
            return CupertinoPageRoute(builder: (_) => const PaymentView());
          case "/home":
            return CupertinoPageRoute(builder: (_) => LayoutView());

          case "/product":
            return CupertinoPageRoute(builder: (_) => const ProductListView());

          default:
            return CupertinoPageRoute(builder: (_) => const Text("EMPTY"));
        }
      },
      // home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutView(),
    );
  }
}
