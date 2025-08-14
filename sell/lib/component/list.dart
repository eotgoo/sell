import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppListMenu extends StatelessWidget {
  final Function? onTap;
  final String title;
  final String trailing;
  const AppListMenu(
      {super.key, this.onTap, required this.title, this.trailing = ""});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          onTap!();
        },
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            children: [
              Expanded(child: Text(title)),
              if (trailing != "")
                Text(
                  trailing,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              if (onTap != null)
                Icon(
                  CupertinoIcons.chevron_right,
                  color: Colors.grey,
                )
            ],
          ),
        ));
  }
}
