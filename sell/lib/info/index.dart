import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/address/create.dart';
import 'package:sell/address/index.dart';
import 'package:sell/constant.dart';
import 'package:sell/order/index.dart';
import 'package:sell/order/payment.dart';

import '../component/list.dart';
import '../component/spacing.dart';
import 'personal.dart';

class InfoView extends StatefulWidget {
  const InfoView({super.key});

  @override
  State<InfoView> createState() => _InfoViewState();
}

class _InfoViewState extends State<InfoView> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Colors.white,
          border: appNonBorder,
          middle: Text("Info"),
        ),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: appBackgroundColor,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const VerticalSpacing(),
                  AppListMenu(
                    title: "Personal Information",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => PersonalInformationView()));
                    },
                  ),
                  // const VerticalSpacing(),
                  AppListMenu(
                    title: "My Purchased",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => OrderListView()));
                    },
                  ),
                  AppListMenu(
                    title: "Payment methods",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => PaymentView()));
                    },
                  ),
                  AppListMenu(
                    title: "Address",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => AddressListView()));
                    },
                  ),
                  AppListMenu(
                    title: "Account and Security",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => Text("Sample Menu")));
                    },
                  ),
                  AppListMenu(
                    title: "Language",
                    trailing: "English",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => Text("Sample Menu")));
                    },
                  ),
                  AppListMenu(
                    title: "App Notification",
                    trailing: "On",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => Text("Sample Menu")));
                    },
                  ),
                  const VerticalSpacing(),
                  AppListMenu(
                    title: "About",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => Text("Sample Menu")));
                    },
                  ),
                  AppListMenu(
                    title: "Privacy Settings",
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => Text("Sample Menu")));
                    },
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
