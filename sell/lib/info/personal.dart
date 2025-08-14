import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constant.dart';
import '../component/list.dart';
import '../component/spacing.dart';

class PersonalInformationView extends StatefulWidget {
  const PersonalInformationView({super.key});

  @override
  State<PersonalInformationView> createState() =>
      _PersonalInformationViewState();
}

class _PersonalInformationViewState extends State<PersonalInformationView> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: appBackgroundColor,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Colors.white,
          border: appNonBorder,
          middle: Text("Personal Information"),
        ),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: appBackgroundColor,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const VerticalSpacing(),
                  AppListMenu(
                    title: "Profile Photo",
                    onTap: () {},
                  ),
                  AppListMenu(
                    title: "Name",
                    trailing: "Mike",
                    onTap: () {},
                  ),
                  AppListMenu(
                    title: "Phone Number",
                    trailing: "+16 6156 989",
                    onTap: () {},
                  ),
                  const VerticalSpacing(),
                  AppListMenu(
                    title: "Time Zone",
                    trailing: "UTC",
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
