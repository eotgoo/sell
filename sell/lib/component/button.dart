import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constant.dart';

class AppButton extends StatelessWidget {
  final String title;
  final Color color;
  final Color fontColor;
  final bool block;
  final Function onTap;

  AppButton(
      {super.key,
      required this.title,
      this.color = appPrimaryColor,
      this.fontColor = Colors.white,
      this.block = true,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(color: color, borderRadius: appBorderRadius),
        child: CupertinoButton(
            padding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),
            child: Text(title,
                style: TextStyle(
                    color: fontColor,
                    fontSize: 15,
                    fontFamily: "Noto",
                    fontWeight: FontWeight.w600)),
            onPressed: () {
              onTap();
            }));
  }
}
