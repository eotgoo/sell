import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/component/spacing.dart';

import 'constant.dart';

class LandingView extends StatefulWidget {
  const LandingView({super.key});

  @override
  State<LandingView> createState() => _LandingViewState();
}

class _LandingViewState extends State<LandingView> {
  void auth() {
    Future.delayed(const Duration(seconds: 1)).then(
        (value) => {Navigator.of(context).pushReplacementNamed("/signin")});
  }

  @override
  void initState() {
    auth();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        child: Scaffold(
            body: Container(
                width: MediaQuery.of(context).size.width,
                // color: appPrimaryColor,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Icon(
                    //   Icons.run_circle_sharp,
                    //   size: 100,
                    //   color: Colors.white,
                    // ),
                    FlutterLogo(
                      size: 100,
                    ),
                    VerticalSpacing(),
                    Text(
                      "COSMIC SHOP",
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: appPrimaryColor),
                    ),
                  ],
                ))));
  }
}
